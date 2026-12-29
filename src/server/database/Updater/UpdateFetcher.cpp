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

#include "UpdateFetcher.h"
#include "CryptoHash.h"
#include "DBUpdater.h"
#include "Field.h"
#include "Log.h"
#include "QueryResult.h"
#include "Util.h"
#include <boost/filesystem/directory.hpp>
#include <boost/filesystem/operations.hpp>
#include <fstream>
#include <sstream>

using namespace boost::filesystem;

struct UpdateFetcher::DirectoryEntry
{
    DirectoryEntry(Path const& path_, State state_) : path(path_), state(state_) { }

    Path const path;
    State const state;
};

UpdateFetcher::UpdateFetcher(Path const& sourceDirectory,
    std::function<void(std::string const&)> const& apply,
    std::function<void(Path const& path)> const& applyFile,
    std::function<QueryResult(std::string const&)> const& retrieve) :
        _sourceDirectory(std::make_unique<Path>(sourceDirectory)), _apply(apply), _applyFile(applyFile),
        _retrieve(retrieve)
{
}

UpdateFetcher::~UpdateFetcher() = default;

UpdateFetcher::LocaleFileStorage UpdateFetcher::GetFileList() const
{
    LocaleFileStorage files;
    DirectoryStorage directories = ReceiveIncludedDirectories();
    for (auto const& entry : directories)
        FillFileListRecursively(entry.path, files, entry.state, 1);

    return files;
}

void UpdateFetcher::FillFileListRecursively(Path const& path, LocaleFileStorage& storage, State const state, uint32 const depth) const
{
    static uint32 const MAX_DEPTH = 10;
    static directory_iterator const end;

    for (directory_iterator itr(path); itr != end; ++itr)
    {
        if (is_directory(itr->path()))
        {
            if (depth < MAX_DEPTH)
                FillFileListRecursively(itr->path(), storage, state, depth + 1);
        }
        else if (itr->path().extension() == ".sql")
        {
            TC_LOG_TRACE("sql.updates", "Added locale file \"{}\".", itr->path().filename().generic_string());

            LocaleFileEntry const entry = { itr->path(), state };

            // Check for doubled filenames
            // Because elements are only compared by their filenames, this is ok
            if (storage.contains(entry))
            {
                TC_LOG_FATAL("sql.updates", "Duplicate filename \"{}\" occurred. Because updates are ordered " \
                    "by their filenames, every name needs to be unique!", itr->path().generic_string());

                throw UpdateException("Updating failed, see the log for details.");
            }

            storage.insert(entry);
        }
    }
}

UpdateFetcher::DirectoryStorage UpdateFetcher::ReceiveIncludedDirectories() const
{
    DirectoryStorage directories;

    QueryResult const result = _retrieve("SELECT `path`, `state` FROM `updates_include`");
    if (!result)
        return directories;

    do
    {
        Field* fields = result->Fetch();

        std::string path = fields[0].GetString();
        if (path.starts_with("$"))
            path = _sourceDirectory->generic_string() + path.substr(1);

        Path const p(path);

        if (!is_directory(p))
        {
            // Classic 1.60 fork: the player packages leave out sql/old (the archived TrinityCore updates, 4 GB); that is expected there.
            if (AppliedFileEntry::StateConvert(fields[1].GetStringView()) == ARCHIVED)
                TC_LOG_DEBUG("sql.updates", "DBUpdater: Archived update include directory \"{}\" is not here, skipped.", p.generic_string());
            else
                TC_LOG_WARN("sql.updates", "DBUpdater: Given update include directory \"{}\" does not exist, skipped!", p.generic_string());
            continue;
        }

        DirectoryEntry const entry = { p, AppliedFileEntry::StateConvert(fields[1].GetStringView()) };
        directories.push_back(entry);

        TC_LOG_TRACE("sql.updates", "Added applied file \"{}\" from remote.", p.filename().generic_string());

    } while (result->NextRow());

    return directories;
}

UpdateFetcher::AppliedFileStorage UpdateFetcher::ReceiveAppliedFiles() const
{
    AppliedFileStorage map;

    QueryResult result = _retrieve("SELECT `name`, `hash`, `state`, UNIX_TIMESTAMP(`timestamp`) FROM `updates` ORDER BY `name` ASC");
    if (!result)
        return map;

    do
    {
        Field* fields = result->Fetch();

        AppliedFileEntry const entry = { fields[0].GetString(), fields[1].GetString(),
            AppliedFileEntry::StateConvert(fields[2].GetStringView()), fields[3].GetUInt64() };

        map.insert(std::make_pair(entry.name, entry));
    }
    while (result->NextRow());

    return map;
}

std::string UpdateFetcher::ReadSQLUpdate(boost::filesystem::path const& file) const
{
    // Classic 1.60 fork: read the raw bytes on every platform (see SqlFileHashes for the two hashes made from them)
    std::ifstream in(file.c_str(), std::ios::binary);
    if (!in.is_open())
    {
        TC_LOG_FATAL("sql.updates", "Failed to open the sql update \"{}\" for reading! "
                     "Stopping the server to keep the database integrity, "
                     "try to identify and solve the issue or disable the database updater.",
                     file.generic_string());

        throw UpdateException("Opening the sql update failed!");
    }

    auto update = [&in]  {
        std::ostringstream ss;
        ss << in.rdbuf();
        return ss.str();
    }();

    in.close();
    return update;
}

namespace
{
// Classic 1.60 fork: a SQL file has two possible stored hashes. Before 2026-10-14 the file was read in text mode, which turns
// CRLF into LF only on Windows: files with CRLF bytes in their git copy (the world baselines have line breaks inside text
// strings) were stored with the LF hash by Windows and the raw hash by Linux. Both mean "already applied"; the LF hash is the one
// stored from now on, so a database moved between Windows and Linux never re-runs a file just because of line endings.
struct SqlFileHashes
{
    std::string Normalized; // CRLF -> LF, the hash stored from now on
    std::string Raw;        // bytes as they are (what Linux stored before)

    bool Matches(std::string const& stored) const { return stored == Normalized || stored == Raw; }
};

SqlFileHashes HashSqlFile(std::string const& raw)
{
    std::string normalized = raw;
    std::size_t out = 0;
    for (std::size_t i = 0; i < normalized.size(); ++i)
        if (normalized[i] != '\r' || i + 1 >= normalized.size() || normalized[i + 1] != '\n')
            normalized[out++] = normalized[i];
    normalized.resize(out);

    return { ByteArrayToHexStr(Trinity::Crypto::SHA1::GetDigestOf(normalized)), ByteArrayToHexStr(Trinity::Crypto::SHA1::GetDigestOf(raw)) };
}

// Classic 1.60 fork: custom files whose only change since they shipped is in their -- comment lines (2026-12-03: a
// contributor's name taken out of the comments). A database that holds the hash of the shipped file gets the new hash
// stored without running the file again, so the edit does not re-run these files and every custom file after them.
// Add a row here only when nothing but comment lines changed.
struct CommentOnlyEdit
{
    char const* File;
    char const* ShippedHash; // hash of the file as it shipped (CRLF -> LF)
};

CommentOnlyEdit const CommentOnlyEdits[] =
{
    { "2026_11_12_34_world_classic_tome_of_divinity_handout.sql", "0117D764D0D17EBB7C24089635FCD7B9ADE9105E" },
    { "2026_11_12_35_world_classic_sm_whitemane_resurrection.sql", "3789C3E2305014E9C1BF4BB29CE33D24D87914FB" },
    { "2026_11_12_36_world_forever_whispering_horror_one_spawn.sql", "1524665893F4AF54C606E21B90EFB95097BB0E8B" },
    { "2026_11_12_37_world_classic_baron_rivendare_no_evade_on_pull.sql", "4FF4605FB771AB74BAE5882753CFD65A4B5016A5" },
    { "2026_11_12_38_world_forever_goldshire_jason_mathers_fish.sql", "6AA65825BB75872B62E1F70F4C6D353DB1D37825" },
    { "2026_11_16_59_world_local_clean_rows_from_replaced_files.sql", "606024E7689EA21BB63185A14741295EA5CA57FF" },
    { "2026_11_16_60_world_local_quest_and_spawn_repairs.sql", "F14C9DC98523043282F570ABEA8EB0BEB9A0EA8F" },
    { "2026_11_16_61_world_local_banner_focus_and_grunt.sql", "5EDEEE055BB08FB5484467B0AA81E7370E19C303" },
    { "2026_11_16_62_world_local_lakeshire_poster.sql", "DE7DD03471E2904918123CF115C6618D0F290316" },
    { "2026_11_16_63_world_local_lakeshire_poster_height.sql", "0D16CE39BD5A8E3C58074EB88062C5BA74E7DE47" },
    { "2026_11_16_64_world_local_warpwood_crusher_scale.sql", "B4B52BB3BE6BF4E8771237462917C74E71C335BD" },
    { "2026_11_16_65_world_local_darnassus_guild_vault.sql", "3781F4FE5177B0C23CF508F0E3AA8CC657512CB5" },
    { "2026_11_16_66_world_local_respawn_three_zones.sql", "093DA61D84CAEA0F3569E854EF6193654575604E" },
    { "2026_11_16_67_world_local_respawn_open_world.sql", "4A43D501BD7C77BE68ED989B8E3F37C34C973CB6" },
    { "2026_11_16_68_world_local_quest_and_spawn_repairs_held.sql", "1CA94CF6D776145A8EEBAE3891AB1060EF97CEAE" },
    { "2026_11_16_69_world_local_daggerfang_pool.sql", "8045D78037701E4D9B9E3EDA8EF8A85DC6D685D6" },
    { "2026_11_16_70_world_local_whispering_forest_longtooth_horror.sql", "7A9852F76CAF0C333B402EBF62AFDD393B9A46F3" },
    { "2026_11_16_71_world_local_lynessa_spawn.sql", "EEF3560C3B2DB77129EFC4B8476EA41BAACEFF38" },
    { "2026_11_16_72_world_local_rethban_objective.sql", "448B8D7E08167016D09893BF6687460BCDE19477" },
    { "2026_11_16_73_world_local_banner_of_the_fallen_objective.sql", "FABB685102FB2ADBE28A2ACEB99785D59FF7BA09" },
    // 0.1.44: a first name taken out of the comments; these hashes are the copies dev databases applied before that.
    { "2026_12_13_50_hotfixes_forever_live_ruru_texts_1212.sql", "041B1BE062AB6B30C48F6B929A4EC3D03D519908" },
    { "2026_12_13_51_hotfixes_forever_live_pushes_114969_115019.sql", "3979189AAEE616000D8F7BA14720183258DFA5CE" },
    { "2026_12_11_59_world_forever_antonio_bolero_menu.sql", "5AD28093F9E710F3BFFF9AA429763045137938F8" },
    { "2026_12_13_44_world_forever_mokvar_tier05_unlocks.sql", "F89F0CD39562FB9317C53F8A894389E34C095556" },
    { "2026_12_13_89_world_forever_raid_melee_live.sql", "E875984B2A68534F63C478EE67D279C00FF91056" },
    { "2026_12_15_70_world_forever_live_sniff_fixes_1215.sql", "8BE59742233EE3D9F8EFECD8A46EFB4E29B0E4F5" },
    { "2026_12_14_89_world_forever_raid_loot_best_guess_orphans.sql", "79C21C25A80875AD1673068E74DD28FA2085E7C3" },
    { "2026_12_16_80_world_forever_barrow_best_guess_fights.sql", "8F7ED25ABAB646C650F2849D6007EA4FF5F9D0AB" },
    { "2026_12_16_81_world_forever_barrow_best_guess_south_trash.sql", "52155289D03BF467E76BB650DCF94EADBA9C5AA6" },
    { "2026_12_16_82_world_forever_barrow_best_guess_umbrinoth.sql", "6A0D8B50CD3FC95A90267B7FE471999A406E6F1D" },
    { "2026_12_17_33_world_forever_open_world_elite_melee_level_band.sql", "07E7CCB9C4675888AF03FEF05B537BBC0DD411F4" },
    { "2026_12_17_80_world_forever_hyjal_summit_trash.sql", "AEC02C10A9255624EF54A9BC50C42D5C9498938E" },
    { "2026_12_17_81_world_forever_hyjal_summit_best_guess_fights.sql", "A51A29A921FE7AAAD636ED714871561B2623D435" },
    { "2026_12_17_83_world_forever_hyjal_summit_portal_between_torches.sql", "F5243DB024E65F10D494128DDB570A011416BA6E" },
    { "2026_12_19_40_world_classic_ruru_creature_names.sql", "913FA35221A5FF5F19167A36D77385ED02F177E1" },
    { "2026_12_19_81_world_forever_barrow_umbrinoth_slash_mark_fix.sql", "2B707624E1AB5129E746AFD40FE97396438A0569" },
    // 0.1.45: the public and the repack copy of this file differ only in comment lines (the public one has the credit header);
    // a server that ran either copy keeps it as done, so the spawns it restored are not put back twice.
    { "2026_11_02_29_world_forever_spawns_restore_anocore.sql", "1BA15240A4566138F69FE7B3ACC137D263701BBA" },
    { "2026_11_02_29_world_forever_spawns_restore_anocore.sql", "804342FCDB57687648F957F7A768CEE97D6FF3F9" },
    // the same for the 70291 auth move: only its first comment line differs between the public and the repack copy.
    { "2026_10_09_01_auth_forever_move_to_70291.sql", "961D0CF521D870EFBA6DEAAB6B5CCD87ED951712" },
    { "2026_10_09_01_auth_forever_move_to_70291.sql", "42FB63A2B82375986B68C957EE862AD78A34B4A5" },
    // sealed writ drops: source names taken out of the header after dev had run it.
    { "2026_12_26_80_world_forever_sealed_writs_drop_as_live.sql", "43CFACB37D0D14CEB5D820FED5E67345B9992458" },
    // 0.1.45: comments about how a value was found reworded; these hashes are the copies dev databases applied before that.
    { "2026_12_13_53_world_forever_mapping_the_way_forward.sql", "95DE6104D26BBC6ED8737C5E8576D21EBC98BE10" },
    { "2026_12_20_16_world_forever_player_quest_reports_alonso_rokalim_toxins.sql", "DC1514AF6CA8E2D0DC46F43D85D8E0DE0D817FF1" },
    { "2026_12_20_19_world_forever_apprentice_riding_option_paladin_warlock.sql", "B1EE025CA2BF0AFFFC9A85D23B58BB5A17739FAD" },
    { "2026_12_20_82_world_forever_hyjal_summit_way_in_client_swirl.sql", "8E5F13916CD4F518A2F8311DBA934059A706BE5F" },
    { "2026_12_20_83_world_forever_safe_loc_facing_degrees.sql", "221653F05F92AE92704B2FD8A50CBEA27C73CD6B" },
    { "2026_12_21_55_world_forever_teldrassil_lashers_rares_live_pins.sql", "4BF9F11443A1B5EA8ABFF85350F9F52DFDAB5B6B" },
    { "2026_12_21_57_world_forever_escaping_banethil_escort.sql", "B2BA1FC581395171C3E322C26DE7135FA6A9C008" },
    { "2026_12_21_70_world_forever_barkskin_burrow_live_spots.sql", "4B1374C03757D7791E5173A480F92F2009A1F71D" },
    { "2026_12_21_71_world_forever_rathiril_sits_in_his_chair.sql", "6EA9D1A924B85A0C7674BCF37EE326E3343B63E1" },
    { "2026_12_21_72_world_forever_stv_quest_map_points.sql", "EA894D4217FE8AD47CEC964331CD7C13843E1F34" },
    { "2026_12_21_79_world_forever_quest_poi_keeshan_olgra_yelmak.sql", "9D5A69CD5F2031B96CDDE00CAA33CD56F607EE85" },
    { "2026_12_21_90_world_forever_fork_quest_and_object_fixes.sql", "437D7DAD4480154FDBB691FA47544AF416515E56" },
    { "2026_12_22_50_world_forever_kinweelay_chain_gelman_trainer.sql", "A216F0ED20E323D94AEF2207E28A32092A7176BA" },
    { "2026_12_22_51_world_forever_image_of_archmage_modera_hologram.sql", "1789C99DE5DD070B82A932AB1D7CAF76E911B3F9" },
    { "2026_12_22_52_world_forever_library_books_live_spots.sql", "0F748EA15608C064554499042EB202E0892E2875" },
    { "2026_12_23_80_world_forever_dalaran_tele_and_ground_heights.sql", "1E1307C25D43955D3D0992026C1EC663D0B14D2E" },
    { "2026_12_23_83_world_forever_city_of_dalaran_exit.sql", "E137DCC30B0E7D82D7A80174889321E4ABC6C8C3" },
    { "2026_12_25_00_world_forever_tele_dalaran_on_the_city.sql", "3F98FB0DEADAE172DE1582E2DE11ED1B9692A7D1" },
    { "2026_12_25_21_world_forever_open_world_npc_fixes_1225.sql", "7677ABE0B5ECCCD3D10DD1952DA8494F65DECD5B" },
    { "2026_12_25_22_world_forever_open_world_repair_bot_vanilla_fixes.sql", "CE74A2E5DAE6F3D25C9D18EAB9CE7599361212F2" },
    { "2026_12_25_23_world_forever_open_world_restore_doubles.sql", "4BAC968A9934E5909C3F5683D4E77F5887188CAD" },
    { "2026_12_25_24_world_forever_open_world_combat_live_1225.sql", "55CAB20253CBF08E5F627053CEC5309FB9A4712C" },
    { "2026_12_25_25_world_forever_open_world_combat_live_31_50.sql", "92C0C033FB5AFD665627CEAF82986EB58B462D47" },
    { "2026_12_25_26_world_forever_open_world_combat_live_51_60.sql", "937B32A2F2D37F04B989E0B2DDA4D54A0B8212E5" },
    { "2026_12_25_41_world_classic_alterac_valley_creature_health.sql", "0A32AF60FAC64BB34B2ED4286D23C35FB975F49C" },
    { "2026_12_25_71_world_classic_dungeon_casts_live.sql", "4CC76A4566CE3246B8DF5B6E691DB6E55062A235" },
    { "2026_12_26_17_world_forever_hyjal_summit_jereman_quests_1225.sql", "D0ED55D2E87ACE2F410CB3CED262801A6595790B" },
    { "2026_12_26_32_world_forever_talking_npcs_live.sql", "439EC3967786D5EEBDF001FC95F11883AAA454E6" },
    { "2026_12_26_62_world_classic_ghost_run_back.sql", "E901BD611248F351B3532A7392FE92449928FA19" },
};

bool IsCommentOnlyEdit(std::string const& fileName, std::string const& storedHash)
{
    for (CommentOnlyEdit const& edit : CommentOnlyEdits)
        if (fileName == edit.File && StringEqualI(storedHash, edit.ShippedHash))
            return true;
    return false;
}
}

UpdateResult UpdateFetcher::Update(bool const redundancyChecks,
                                   bool const allowRehash,
                                   bool const archivedRedundancy,
                                   int32 const cleanDeadReferencesMaxCount) const
{
    LocaleFileStorage const available = GetFileList();
    AppliedFileStorage applied = ReceiveAppliedFiles();

    size_t countRecentUpdates = 0;
    size_t countArchivedUpdates = 0;

    // Count updates
    for (auto const& [_, appliedFile] : applied)
        if (appliedFile.state == RELEASED)
            ++countRecentUpdates;
        else
            ++countArchivedUpdates;

    // Fill hash to name cache
    HashToFileNameStorage hashToName;
    for (auto const& [name, appliedFile] : applied)
        hashToName.try_emplace(appliedFile.hash, name);

    size_t importedUpdates = 0;

    // Classic 1.60 fork: our custom files build on each other (a later file changes rows an earlier one writes, e.g. the sniff
    // import and the fixes after it). Once a custom file is applied again because it changed, every later custom file is applied
    // again too, else the earlier file silently undoes their changes (2026-10-05: the skinning fix lost to a re-run sniff import).
    // All custom files are written to be safe to run again, except the world baselines: they are a dump of the world at their
    // place in the update order (plain VALUES lists that only fit the table layouts of that moment), so they are never applied
    // again; a change to the rows they hold belongs in a new custom file.
    auto isCustomFile = [](Path const& path) { return path.generic_string().find("/custom/") != std::string::npos; };
    auto isBaselineFile = [&](Path const& path) { return isCustomFile(path) && path.filename().string().find("_baseline_") != std::string::npos; };
    bool reapplyLaterCustomFiles = false;

    for (auto const& availableQuery : available)
    {
        std::string availableQueryFilename = availableQuery.first.filename().string();

        TC_LOG_DEBUG("sql.updates", "Checking update \"{}\"...", availableQueryFilename);

        AppliedFileStorage::const_iterator iter = applied.find(availableQueryFilename);
        if (iter != applied.end())
        {
            // If redundancy is disabled, skip it, because the update is already applied.
            if (!redundancyChecks)
            {
                TC_LOG_DEBUG("sql.updates", ">> Update is already applied, skipping redundancy checks.");
                applied.erase(iter);
                continue;
            }

            // If the update is in an archived directory and is marked as archived in our database, skip redundancy checks (archived updates never change).
            if (!archivedRedundancy && (iter->second.state == ARCHIVED) && (availableQuery.second == ARCHIVED))
            {
                TC_LOG_DEBUG("sql.updates", ">> Update is archived and marked as archived in database, skipping redundancy checks.");
                applied.erase(iter);
                continue;
            }
        }

        // Calculate a Sha1 hash based on query content.
        SqlFileHashes const hashes = HashSqlFile(ReadSQLUpdate(availableQuery.first));
        std::string const& hash = hashes.Normalized;

        UpdateMode mode = MODE_APPLY;

        // Update is not in our applied list
        if (iter == applied.end())
        {
            // Catch renames (different filename, but same hash)
            HashToFileNameStorage::const_iterator hashIter = hashToName.find(hashes.Normalized);
            if (hashIter == hashToName.end())
                hashIter = hashToName.find(hashes.Raw);
            if (hashIter != hashToName.end())
            {
                // Check if the original file was removed. If not, we've got a problem.
                LocaleFileStorage::const_iterator localeIter = available.find(hashIter->second);

                // Conflict!
                if (localeIter != available.end())
                {
                    TC_LOG_WARN("sql.updates", ">> It seems like the update \"{}\" \'{}\' was renamed, but the old file is still there! "
                        "Treating it as a new file! (It is probably an unmodified copy of the file \"{}\")",
                            availableQueryFilename, hash.substr(0, 7),
                                localeIter->first.filename().string());
                }
                // It is safe to treat the file as renamed here
                else
                {
                    TC_LOG_INFO("sql.updates", ">> Renaming update \"{}\" to \"{}\" \'{}\'.",
                        hashIter->second, availableQueryFilename, hash.substr(0, 7));

                    RenameEntry(hashIter->second, availableQueryFilename);
                    applied.erase(hashIter->second);
                    continue;
                }
            }
            // Apply the update if it was never seen before.
            else
            {
                TC_LOG_INFO("sql.updates", ">> Applying update \"{}\" \'{}\'...",
                    availableQueryFilename, hash.substr(0, 7));
            }
        }
        // Rehash the update entry if it exists in our database with an empty hash.
        else if (allowRehash && iter->second.hash.empty())
        {
            mode = MODE_REHASH;

            TC_LOG_INFO("sql.updates", ">> Re-hashing update \"{}\" \'{}\'...", availableQueryFilename,
                hash.substr(0, 7));
        }
        else
        {
            bool const sameFile = hashes.Matches(iter->second.hash);

            // A changed baseline is not run again (see isBaselineFile); only its hash is updated.
            if (!sameFile && isBaselineFile(availableQuery.first))
            {
                mode = MODE_REHASH;

                TC_LOG_ERROR("sql.updates", ">> Baseline \"{}\" changed \'{}\' -> \'{}\'. Baselines are never applied again (not safe to "
                    "re-run on a finished database), only re-hashed. Rows it should change belong in a new sql/custom file.",
                    availableQueryFilename, iter->second.hash.substr(0, 7), hash.substr(0, 7));
            }
            // Only comment lines changed since it shipped (see CommentOnlyEdits): store the new hash, do not run it.
            else if (!sameFile && IsCommentOnlyEdit(availableQueryFilename, iter->second.hash))
            {
                mode = MODE_REHASH;

                TC_LOG_INFO("sql.updates", ">> Re-hashing update \"{}\" \'{}\' -> \'{}\' (only comment lines changed)...",
                    availableQueryFilename, iter->second.hash.substr(0, 7), hash.substr(0, 7));
            }
            // If the hash of the files differs from the one stored in our database, reapply the update (because it changed).
            else if (!sameFile)
            {
                TC_LOG_INFO("sql.updates", ">> Reapplying update \"{}\" \'{}\' -> \'{}\' (it changed)...", availableQueryFilename,
                    iter->second.hash.substr(0, 7), hash.substr(0, 7));
            }
            else if (reapplyLaterCustomFiles && isCustomFile(availableQuery.first) && !isBaselineFile(availableQuery.first))
            {
                TC_LOG_INFO("sql.updates", ">> Reapplying update \"{}\" \'{}\' (an earlier custom file was applied again)...",
                    availableQueryFilename, hash.substr(0, 7));
            }
            // Same file, stored with the raw hash of an older Linux build: store the line-ending independent hash, do not run it.
            else if (iter->second.hash != hash)
            {
                mode = MODE_REHASH;

                TC_LOG_INFO("sql.updates", ">> Re-hashing update \"{}\" \'{}\' -> \'{}\' (same file, line-ending independent hash)...",
                    availableQueryFilename, iter->second.hash.substr(0, 7), hash.substr(0, 7));
            }
            else
            {
                // If the file wasn't changed and just moved, update its state (if necessary).
                if (iter->second.state != availableQuery.second)
                {
                    TC_LOG_DEBUG("sql.updates", ">> Updating the state of \"{}\" to \'{}\'...",
                        availableQueryFilename, AppliedFileEntry::StateConvert(availableQuery.second));

                    UpdateState(availableQueryFilename, availableQuery.second);
                }

                TC_LOG_DEBUG("sql.updates", ">> Update is already applied and matches the hash \'{}\'.", hash.substr(0, 7));

                applied.erase(iter);
                continue;
            }
        }

        uint32 speed = 0;
        AppliedFileEntry const file = { availableQueryFilename, hash, availableQuery.second, 0 };

        switch (mode)
        {
            case MODE_APPLY:
                speed = Apply(availableQuery.first);
                if (iter != applied.end() && isCustomFile(availableQuery.first))
                    reapplyLaterCustomFiles = true;
                [[fallthrough]];
            case MODE_REHASH:
                UpdateEntry(file, speed);
                break;
        }

        if (iter != applied.end())
            applied.erase(iter);

        if (mode == MODE_APPLY)
            ++importedUpdates;
    }

    // Classic 1.60 fork: without any archived include directory (the player packages leave out sql/old) every archived update the
    // base dump recorded looked missing: about 10,000 warning lines and a "Cleanup is disabled" error at every start. Those entries
    // are left as they are (never deleted, so a checkout with sql/old still knows them) and counted in one line.
    {
        bool anyArchivedDirectory = false;
        for (DirectoryEntry const& directory : ReceiveIncludedDirectories())
            if (directory.state == ARCHIVED)
                anyArchivedDirectory = true;

        if (!anyArchivedDirectory)
        {
            size_t notShipped = 0;
            for (auto itr = applied.begin(); itr != applied.end();)
            {
                if (itr->second.state == ARCHIVED)
                {
                    itr = applied.erase(itr);
                    ++notShipped;
                }
                else
                    ++itr;
            }
            if (notShipped)
                TC_LOG_INFO("sql.updates", ">> {} archived updates are recorded as applied; their folder (sql/old) is not part of this "
                    "package, so they are left as they are.", notShipped);
        }
    }

    // Cleanup up orphaned entries (if enabled)
    if (!applied.empty())
    {
        bool const doCleanup = (cleanDeadReferencesMaxCount < 0) || (applied.size() <= static_cast<size_t>(cleanDeadReferencesMaxCount));

        for (auto const& entry : applied)
        {
            TC_LOG_WARN("sql.updates", ">> The file \'{}\' was applied to the database, but is missing in" \
                " your update directory now!", entry.first);

            if (doCleanup)
                TC_LOG_INFO("sql.updates", "Deleting orphaned entry \'{}\'...", entry.first);
        }

        if (doCleanup)
            CleanUp(applied);
        else
        {
            TC_LOG_ERROR("sql.updates", "Cleanup is disabled! There were {} dirty files applied to your database, " \
                "but they are now missing in your source directory!", applied.size());
        }
    }

    return UpdateResult(importedUpdates, countRecentUpdates, countArchivedUpdates);
}

uint32 UpdateFetcher::Apply(Path const& path) const
{
    using Time = std::chrono::high_resolution_clock;

    // Benchmark query speed
    auto const begin = Time::now();

    // Update database
    _applyFile(path);

    // Return the time it took the query to apply
    return uint32(std::chrono::duration_cast<std::chrono::milliseconds>(Time::now() - begin).count());
}

void UpdateFetcher::UpdateEntry(AppliedFileEntry const& entry, uint32 const speed) const
{
    std::string const update = Trinity::StringFormat(R"(REPLACE INTO `updates` (`name`, `hash`, `state`, `speed`) VALUES ("{}", "{}", '{}', {}))",
        entry.name, entry.hash, entry.GetStateAsString(), speed);

    // Update database
    _apply(update);
}

void UpdateFetcher::RenameEntry(std::string const& from, std::string const& to) const
{
    // Delete the target if it exists
    {
        std::string const update = "DELETE FROM `updates` WHERE `name`=\"" + to + "\"";

        // Update database
        _apply(update);
    }

    // Rename
    {
        std::string const update = "UPDATE `updates` SET `name`=\"" + to + "\" WHERE `name`=\"" + from + "\"";

        // Update database
        _apply(update);
    }
}

void UpdateFetcher::CleanUp(AppliedFileStorage const& storage) const
{
    if (storage.empty())
        return;

    std::stringstream update;
    size_t remaining = storage.size();

    update << "DELETE FROM `updates` WHERE `name` IN(";

    for (auto const& entry : storage)
    {
        update << "\"" << entry.first << "\"";
        if ((--remaining) > 0)
            update << ", ";
    }

    update << ")";

    // Update database
    _apply(update.str());
}

void UpdateFetcher::UpdateState(std::string const& name, State const state) const
{
    std::string const update = Trinity::StringFormat(R"(UPDATE `updates` SET `state`='{}' WHERE `name`="{}")", AppliedFileEntry::StateConvert(state), name);

    // Update database
    _apply(update);
}

std::string UpdateFetcher::PathCompare::MakeComparisonObject(LocaleFileEntry const& arg)
{
    return arg.first.filename().string();
}
