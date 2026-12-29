/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "ToolStatus.h"
#include "StringFormat.h"
#include <boost/filesystem/operations.hpp>
#include <algorithm>
#include <atomic>
#include <cerrno>
#include <cstdlib>
#include <cstring>
#include <mutex>
#include <set>
#include <thread>

#ifdef _WIN32
#include <Windows.h>
#else
#include <unistd.h>
#endif

namespace Trinity::ToolStatus
{
namespace
{
    char const* ToolName = "tool";
    std::string ErrorFilePath = ERROR_FILE_NAME;
    std::atomic<bool> Stopping = false;
    thread_local char CurrentFileName[256] = { };

    std::mutex SkippedFilesLock;
    std::set<std::string, std::less<>> SkippedFiles;

    // No memory is allocated here: it also runs when there is none left
    void WriteErrorFile(char const* message, char const* file)
    {
        if (FILE* out = fopen(ErrorFilePath.c_str(), "w"))
        {
            fprintf(out, "%s", message);
            if (file && *file)
                fprintf(out, " (while working on %s)", file);
            fprintf(out, "\n");
            fclose(out);
        }
    }

    void OnOutOfMemory()
    {
        StopWithError(EXIT_OUT_OF_MEMORY, "Not enough memory. Close other programs, then start again; finished steps are kept.");
    }

    uint64 GetFreeMemory()
    {
#ifdef _WIN32
        MEMORYSTATUSEX status = { };
        status.dwLength = sizeof(status);
        if (!GlobalMemoryStatusEx(&status))
            return 0;
        // ullAvailPageFile is what the process can still allocate: the limit that makes an allocation fail with a small page file
        return std::min<uint64>(status.ullAvailPhys, status.ullAvailPageFile);
#elif defined(__linux__)
        // free pages leave out the file cache, which is given back when memory is needed
        uint64 available = 0;
        if (FILE* meminfo = fopen("/proc/meminfo", "r"))
        {
            char line[128];
            unsigned long long kilobytes = 0;
            while (fgets(line, sizeof(line), meminfo))
            {
                if (sscanf(line, "MemAvailable: %llu kB", &kilobytes) == 1)
                {
                    available = kilobytes * 1024;
                    break;
                }
            }
            fclose(meminfo);
        }
        return available;
#else
        return 0;
#endif
    }

#if defined(_WIN32) && defined(_M_X64)
    LPTOP_LEVEL_EXCEPTION_FILTER PreviousFilter = nullptr;

    // Prints where the tool crashed as offsets into this exe, so that a player's install log is enough to look the crash up in the pdb
    LONG WINAPI PrintCrashLocation(EXCEPTION_POINTERS* exception)
    {
        DWORD64 const base = reinterpret_cast<DWORD64>(GetModuleHandleW(nullptr));
        CONTEXT context = *exception->ContextRecord;
        printf("\nCRASH 0x%08lX at exe+0x%llX, please report these lines:\n", exception->ExceptionRecord->ExceptionCode, context.Rip - base);
        printf("  %s%s%s\n", ToolName, CurrentFileName[0] ? " working on " : "", CurrentFileName);
        for (int32 frame = 0; frame < 32 && context.Rip; ++frame)
        {
            DWORD64 imageBase = 0;
            PRUNTIME_FUNCTION function = RtlLookupFunctionEntry(context.Rip, &imageBase, nullptr);
            printf("  %s+0x%llX\n", imageBase == base ? "exe" : "other", context.Rip - (imageBase ? imageBase : base));
            if (function)
            {
                PVOID handlerData = nullptr;
                DWORD64 establisherFrame = 0;
                RtlVirtualUnwind(UNW_FLAG_NHANDLER, imageBase, context.Rip, function, &context, &handlerData, &establisherFrame, nullptr);
            }
            else
            {
                // a leaf function: the return address is on top of the stack
                context.Rip = *reinterpret_cast<DWORD64*>(context.Rsp);
                context.Rsp += 8;
            }
        }
        fflush(stdout);
        // Without a file name there is nothing the exit code does not say already
        if (CurrentFileName[0] && !Stopping.exchange(true))
            WriteErrorFile("The tool crashed", CurrentFileName);
        return PreviousFilter ? PreviousFilter(exception) : EXCEPTION_CONTINUE_SEARCH;
    }
#endif
}

void Start(char const* toolName, bool writeCrashReport /*= true*/)
{
    ToolName = toolName;

    boost::system::error_code error;
    boost::filesystem::path const workDir = boost::filesystem::current_path(error);
    if (!error)
        ErrorFilePath = (workDir / ERROR_FILE_NAME).string();
    remove(ErrorFilePath.c_str());

    std::set_new_handler(&OnOutOfMemory);

#if defined(_WIN32) && defined(_M_X64)
    LPTOP_LEVEL_EXCEPTION_FILTER const previous = SetUnhandledExceptionFilter(&PrintCrashLocation);
    if (writeCrashReport)
        PreviousFilter = previous;
#else
    (void)writeCrashReport;
#endif
}

void StopWithError(ExitCode code, char const* message)
{
    // The first thread that stops the run says why, the others wait here for the end of the process
    if (Stopping.exchange(true))
        while (true)
            std::this_thread::sleep_for(std::chrono::seconds(1));

    fflush(stdout);
    printf("\nFATAL ERROR (%s): %s", ToolName, message);
    if (CurrentFileName[0])
        printf(" (while working on %s)", CurrentFileName);
    printf("\n");
    fflush(stdout);
    fflush(stderr);
    WriteErrorFile(message, CurrentFileName);
    std::_Exit(code);
}

void StopWriteFailed(std::string const& path)
{
    int const reason = errno;
    boost::system::error_code error;
    boost::filesystem::path folder = boost::filesystem::absolute(path, error).parent_path();
    boost::filesystem::space_info const space = boost::filesystem::space(folder, error);
    uint64 const freeMegabytes = error ? 0 : space.available / (1024 * 1024);

    std::string message;
    if (reason == ENOSPC || (!error && freeMegabytes < 100))
        message = Trinity::StringFormat("The disk is full: {} could not be written ({} MB free). Make room on this drive (building the game data"
            " needs about 45 GB), then start again; finished steps are kept.", path, freeMegabytes);
    else
        message = Trinity::StringFormat("{} could not be written: {} ({} MB free on this drive). Usual causes: an antivirus program, or a folder without"
            " write permission.", path, reason ? strerror(reason) : "write error", freeMegabytes);

    SetCurrentFile({}); // the file it could not write is in the message
    StopWithError(EXIT_WRITE_FAILED, message.c_str());
}

void SetCurrentFile(std::string_view name)
{
    std::size_t const length = std::min(name.length(), sizeof(CurrentFileName) - 1);
    memcpy(CurrentFileName, name.data(), length);
    CurrentFileName[length] = '\0';
}

char const* GetCurrentFile()
{
    return CurrentFileName;
}

void SkipFile(std::string_view name, std::string_view reason)
{
    std::scoped_lock lock(SkippedFilesLock);
    if (SkippedFiles.emplace(name).second)
        printf("DAMAGED FILE: " STRING_VIEW_FMT " (" STRING_VIEW_FMT ")\n", STRING_VIEW_FMT_ARG(name), STRING_VIEW_FMT_ARG(reason));
}

std::size_t GetSkippedFileCount()
{
    std::scoped_lock lock(SkippedFilesLock);
    return SkippedFiles.size();
}

void PrintSkippedFiles(char const* advice)
{
    if (std::size_t const count = GetSkippedFileCount())
        printf("WARNING: %s found " SZFMTD " damaged file(s), see the DAMAGED FILE lines above. %s\n", ToolName, count, advice);
}

uint32 LimitThreadsByMemory(uint32 threads, uint64 bytesPerThread)
{
    threads = std::max(threads, 1u);
    uint64 const freeMemory = GetFreeMemory();
    if (!freeMemory)
        return threads;

    uint32 const limit = uint32(std::clamp<uint64>(freeMemory / bytesPerThread, 1, threads));
    if (limit < threads)
        printf("Using %u thread(s) instead of %u: only %.1f GB of memory is free.\n", limit, threads, double(freeMemory) / (1024.0 * 1024.0 * 1024.0));
    return limit;
}

OutputFile::OutputFile(std::string path, char const* mode /*= "wb"*/) : _path(std::move(path)), _file(fopen(_path.c_str(), mode))
{
    if (!_file)
        StopWriteFailed(_path);
}

void OutputFile::Close()
{
    if (!_file)
        return;

    errno = 0;
    bool const failed = ferror(_file) != 0;
    if ((fclose(_file) != 0) | failed)
        StopWriteFailed(_path);
    _file = nullptr;
}
}
