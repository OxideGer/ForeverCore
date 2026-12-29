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

#ifndef TRINITYCORE_TOOL_STATUS_H
#define TRINITYCORE_TOOL_STATUS_H

#include "Define.h"
#include <cstdio>
#include <exception>
#include <new>
#include <string>
#include <string_view>

/**
 * What the map tools share to end cleanly and to say why.
 *
 * - A client file that is damaged is skipped and named (SkipFile), and counted for the line at the end of the run.
 * - A run that can't go on (disk full, out of memory) stops at once with its own exit code (StopWithError). The reason is printed
 *   and also written to extract-error.txt in the folder the tool was started in, where the install scripts read it.
 * - A crash names the file that was being read (Windows).
 */
namespace Trinity::ToolStatus
{
    // 1 = any other error, 2 = mapextractor could not read continent tiles
    enum ExitCode : int
    {
        EXIT_WRITE_FAILED   = 3,
        EXIT_OUT_OF_MEMORY  = 4,
        EXIT_UNEXPECTED     = 5
    };

    inline constexpr char const* ERROR_FILE_NAME = "extract-error.txt";

    void Start(char const* toolName, bool writeCrashReport = true);

    /// Prints the reason, writes it to extract-error.txt and ends the process without waiting for other threads
    [[noreturn]] void StopWithError(ExitCode code, char const* message);

    [[noreturn]] void StopWriteFailed(std::string const& path);

    /// Name of the file this thread works on, for the lines a crash prints
    void SetCurrentFile(std::string_view name);
    char const* GetCurrentFile();

    class CurrentFile
    {
    public:
        explicit CurrentFile(std::string_view name) : _previous(GetCurrentFile()) { SetCurrentFile(name); }
        CurrentFile(CurrentFile const&) = delete;
        CurrentFile& operator=(CurrentFile const&) = delete;
        ~CurrentFile() { SetCurrentFile(_previous); }

    private:
        std::string _previous;
    };

    /// A damaged file: what can't be used of it is left out. Each file is printed once
    void SkipFile(std::string_view name, std::string_view reason);
    std::size_t GetSkippedFileCount();

    /// One line with the number of files SkipFile was called for, nothing when there were none
    void PrintSkippedFiles(char const* advice);

    /// Fewer threads when the free memory is not enough for the wanted number, never less than one
    uint32 LimitThreadsByMemory(uint32 threads, uint64 bytesPerThread);

    /// Work for a thread pool: an exception that leaves a pool thread would end the process without a word
    template <typename Work>
    auto Guarded(Work&& work)
    {
        return [work = std::forward<Work>(work)]() mutable
        {
            try
            {
                work();
            }
            catch (std::bad_alloc const&)
            {
                StopWithError(EXIT_OUT_OF_MEMORY, "Not enough memory.");
            }
            catch (std::exception const& e)
            {
                StopWithError(EXIT_UNEXPECTED, e.what());
            }
        };
    }

    /// main() of a tool: Start, then the work, with a readable end for every exception
    template <typename Main>
    int Run(char const* toolName, Main&& main, bool writeCrashReport = true)
    {
        Start(toolName, writeCrashReport);
        int result = 1;
        Guarded([&] { result = main(); })();
        return result;
    }

    /// Output file. Ends the run when it can't be created or when anything written to it did not reach the disk
    class OutputFile
    {
    public:
        explicit OutputFile(std::string path, char const* mode = "wb");
        OutputFile(OutputFile const&) = delete;
        OutputFile& operator=(OutputFile const&) = delete;
        ~OutputFile() { Close(); }

        FILE* get() const { return _file; }
        void Close();

    private:
        std::string _path;
        FILE* _file;
    };
}

#endif // TRINITYCORE_TOOL_STATUS_H
