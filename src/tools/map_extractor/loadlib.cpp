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

#include "loadlib.h"
#include "StringFormat.h"
#include "ToolStatus.h"
#include <CascLib.h>
#include <algorithm>
#include <limits>

ChunkedFile::ChunkedFile()
{
    data = nullptr;
    data_size = 0;
}

ChunkedFile::~ChunkedFile()
{
    free();
}

bool ChunkedFile::loadFile(std::shared_ptr<CASC::Storage const> mpq, std::string const& fileName, bool log)
{
    free();
    std::unique_ptr<CASC::File> file(mpq->OpenFile(fileName.c_str(), CASC_LOCALE_ALL_WOW, log));
    if (!file)
        return false;

    name = fileName;
    return readData(file.get());
}

bool ChunkedFile::loadFile(std::shared_ptr<CASC::Storage const> mpq, uint32 fileDataId, std::string const& description, bool log)
{
    free();
    std::unique_ptr<CASC::File> file(mpq->OpenFile(fileDataId, CASC_LOCALE_ALL_WOW, log));
    if (!file)
        return false;

    name = description;
    return readData(file.get());
}

bool ChunkedFile::readData(CASC::File* file)
{
    int64 fileSize = file->GetSize();
    if (fileSize < 0 || fileSize > std::numeric_limits<uint32>::max())
    {
        Trinity::ToolStatus::SkipFile(name, "its size can't be read");
        return false;
    }

    data_size = uint32(fileSize);
    data = new uint8[data_size];
    uint32 bytesRead = 0;
    if (!file->ReadFile(data, data_size, &bytesRead) || bytesRead != data_size)
    {
        uint32 const error = GetCascError();
        // Files of content that is not released yet are encrypted, that is not damage
        if (error == ERROR_FILE_ENCRYPTED)
            printf("%s is encrypted\n", name.c_str());
        else
            Trinity::ToolStatus::SkipFile(name, Trinity::StringFormat("only {} of {} bytes could be read: {}", bytesRead, data_size, CASC::HumanReadableCASCError(error)));
        free();
        return false;
    }

    parseChunks();
    if (prepareLoadedData())
        return true;

    Trinity::ToolStatus::SkipFile(name, "it does not start like a map file");
    free();

    return false;
}

bool ChunkedFile::prepareLoadedData()
{
    FileChunk const* chunk = GetChunk("MVER");
    if (!chunk)
        return false;

    // Check version
    file_MVER* version = chunk->As<file_MVER>();
    if (!version || version->ver != FILE_FORMAT_VERSION)
        return false;
    return true;
}

void ChunkedFile::free()
{
    chunks.clear();

    delete[] data;
    data = nullptr;
    data_size = 0;
}

u_map_fcc constexpr InterestingChunks[] =
{
    { .fcc_txt = { 'R', 'E', 'V', 'M' } },
    { .fcc_txt = { 'N', 'I', 'A', 'M' } },
    { .fcc_txt = { 'O', '2', 'H', 'M' } },
    { .fcc_txt = { 'K', 'N', 'C', 'M' } },
    { .fcc_txt = { 'T', 'V', 'C', 'M' } },
    { .fcc_txt = { 'O', 'M', 'W', 'M' } },
    { .fcc_txt = { 'Q', 'L', 'C', 'M' } },
    { .fcc_txt = { 'O', 'B', 'F', 'M' } },
    { .fcc_txt = { 'D', 'H', 'P', 'M' } },
    { .fcc_txt = { 'D', 'I', 'A', 'M' } }
};

bool IsInterestingChunk(u_map_fcc const& fcc)
{
    for (u_map_fcc const& f : InterestingChunks)
        if (f.fcc == fcc.fcc)
            return true;

    return false;
}

void ChunkedFile::parseChunks()
{
    uint8* ptr = GetData();
    uint8 const* const end = GetData() + GetDataSize();
    // Make sure there's enough data to read u_map_fcc struct and the uint32 size after it
    while (end - ptr >= 8)
    {
        u_map_fcc& header = *(u_map_fcc*)ptr;
        if (IsInterestingChunk(header))
        {
            uint32 size = *(uint32*)(ptr + 4);
            if (size > uint64(end - ptr) - 8)
                Trinity::ToolStatus::SkipFile(name, "a chunk runs past the end of the file");
            else
            {
                std::ranges::reverse(header.fcc_txt);

                FileChunk& chunk = chunks.emplace(std::piecewise_construct, std::forward_as_tuple(header.fcc_txt, 4), std::forward_as_tuple(ptr, size, end))->second;
                chunk.parseSubChunks();
            }

            // move to next chunk
            ptr += std::min<uint64>(uint64(size) + 8, end - ptr);
        }
        else
            ++ptr;
    }
}

FileChunk const* ChunkedFile::GetChunk(std::string_view name) const
{
    auto range = chunks.equal_range(name);
    if (std::distance(range.first, range.second) == 1)
        return &range.first->second;

    return nullptr;
}

FileChunk::~FileChunk() = default;

void FileChunk::parseSubChunks()
{
    uint8* ptr = data + 8; // skip self
    while (ptr < data + size && fileEnd - ptr >= 8)
    {
        u_map_fcc& header = *(u_map_fcc*)ptr;
        if (IsInterestingChunk(header))
        {
            uint32 subsize = *(uint32*)(ptr + 4);
            if (subsize < size)
            {
                std::ranges::reverse(header.fcc_txt);

                FileChunk& chunk = subchunks.emplace(std::piecewise_construct, std::forward_as_tuple(header.fcc_txt, 4), std::forward_as_tuple(ptr, subsize, fileEnd))->second;
                chunk.parseSubChunks();
            }

            // move to next chunk
            ptr += std::min<uint64>(uint64(subsize) + 8, fileEnd - ptr);
        }
        else
            ++ptr;
    }
}

FileChunk const* FileChunk::GetSubChunk(std::string_view name) const
{
    auto range = subchunks.equal_range(name);
    if (std::distance(range.first, range.second) == 1)
        return &range.first->second;

    return nullptr;
}
