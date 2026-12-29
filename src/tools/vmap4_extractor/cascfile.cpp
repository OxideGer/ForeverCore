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

#include "cascfile.h"
#include "ToolStatus.h"
#include <CascLib.h>
#include <algorithm>
#include <cstdio>
#include <cstring>

CASCFile::CASCFile(std::shared_ptr<CASC::Storage const> casc, const char* filename, bool warnNoExist /*= true*/) :
    eof(false),
    buffer(nullptr),
    pointer(0),
    size(0),
    name(filename)
{
    std::unique_ptr<CASC::File> file(casc->OpenFile(filename, CASC_LOCALE_ALL_WOW, false));
    if (!file)
    {
        if (warnNoExist || GetCascError() != ERROR_FILE_NOT_FOUND)
            fprintf(stderr, "Can't open %s: %s\n", filename, CASC::HumanReadableCASCError(GetCascError()));
        eof = true;
        return;
    }

    init(file.get(), filename);
}

CASCFile::CASCFile(std::shared_ptr<CASC::Storage const> casc, uint32 fileDataId, std::string const& description, bool warnNoExist /*= true*/) :
    eof(false),
    buffer(nullptr),
    pointer(0),
    size(0),
    name(description)
{
    std::unique_ptr<CASC::File> file(casc->OpenFile(fileDataId, CASC_LOCALE_ALL_WOW, false));
    if (!file)
    {
        if (warnNoExist || GetCascError() != ERROR_FILE_NOT_FOUND)
            fprintf(stderr, "Can't open %s: %s\n", description.c_str(), CASC::HumanReadableCASCError(GetCascError()));
        eof = true;
        return;
    }

    init(file.get(), description.c_str());
}

void CASCFile::init(CASC::File* file, const char* description)
{
    int64 fileSize = file->GetSize();
    if (fileSize == -1)
    {
        fprintf(stderr, "Can't open %s, failed to get size: %s!\n", description, CASC::HumanReadableCASCError(GetCascError()));
        eof = true;
        return;
    }

    size = fileSize;

    uint32 read = 0;
    buffer = new char[size];
    if (!file->ReadFile(buffer, size, &read) || size != read)
    {
        // Files of content that is not released yet are encrypted, that is not damage
        uint32 const error = GetCascError();
        fprintf(stderr, "Can't read %s, size=%u read=%u: %s\n", description, uint32(size), uint32(read), CASC::HumanReadableCASCError(error));
        if (error != ERROR_FILE_ENCRYPTED)
            Trinity::ToolStatus::SkipFile(description, CASC::HumanReadableCASCError(error));
        eof = true;
        return;
    }

    eof = !size;
}

size_t CASCFile::read(void* dest, size_t bytes)
{
    if (eof || !bytes)
    {
        if (bytes)
            memset(dest, 0, bytes);
        return 0;
    }

    if (bytes > size - pointer)
    {
        // Callers do not check how much they got: what the file does not have is 0, not memory that was never set
        size_t const available = size - pointer;
        memset(static_cast<char*>(dest) + available, 0, bytes - available);
        bytes = available;
        eof = true;
    }

    memcpy(dest, &(buffer[pointer]), bytes);

    pointer += bytes;

    return bytes;
}

void CASCFile::seek(size_t offset)
{
    pointer = std::min(offset, size);
    eof = (pointer >= size);
}

void CASCFile::seekRelative(size_t offset)
{
    seek(offset > size - pointer ? size : pointer + offset);
}

bool CASCFile::readChunkHeader(char (&fourcc)[4], uint32& chunkSize)
{
    if (eof || size - pointer < sizeof(fourcc) + sizeof(chunkSize))
    {
        eof = true;
        return false;
    }

    read(fourcc, sizeof(fourcc));
    read(&chunkSize, sizeof(chunkSize));
    std::ranges::reverse(fourcc);

    if (chunkSize > size - pointer)
    {
        Trinity::ToolStatus::SkipFile(name, "a chunk runs past the end of the file, only the part before it is used");
        chunkSize = uint32(size - pointer);
    }
    return true;
}

void CASCFile::close()
{
    delete[] buffer;
    buffer = nullptr;
    eof = true;
}
