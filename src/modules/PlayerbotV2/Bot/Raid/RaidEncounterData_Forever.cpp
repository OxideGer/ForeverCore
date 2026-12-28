#include "RaidEncounters.h"

// The Forever raids: Hyjal Summit (map 2981) and The Barrow Deeps (map 3052), 10 players. Their bosses are the live ids or stand-ins
// of scripts/Custom/Classic/instances/forever_raids (classic_instance_forever_raids.cpp keeps the same lists); the casts are that
// file's spell scripts and the world SQL's SmartAI. A raid map with no rules here is left out of the raid layer altogether (no
// threat hold, no hazard moves, no spread: RaidBrain buckets only the maps RulesForMap names), so both maps are registered even
// where a boss has no row of its own: the generic raid play then covers it.

namespace Playerbot::Raid {

    void RegisterHyjalSummit(RaidRules& r)
    {
        r.name = "Hyjal Summit";
        r.bosses = { 249790, 250070,                     // Bandalar, Old Gloomlurker
                     250080, 250081, 261790,             // Time-Lost Battalion: Basaltus, Vaelorian, Astraea
                     257638, 250071,                     // Sylvestris Dusksong and Stormwraith
                     249787, 253861, 250074,             // Anara (Priestess of the Eclipse), Elder Minderel, Tracker Stillwind
                     250076, 250075, 250077,             // Ancient of Decay, Gharalis, Kathris
                     250082, 250083, 250084, 250085,     // the Council of Thorns
                     250078, 250079 };                   // Nythus, the Wild King

        // BANDALAR (249790). Wild Slash 1250494: a 60 degree cone, 15 y deep (client data), 4900 to everyone in it. Only his tank stands there
        // (hy_bandalar, 28 Dec 2026: it hit up to six bots at once and killed five).
        r.avoidFrontal.push_back({ 249790, 17.0f, 30.0f, Who::NonTank, 0.0f, 100.0f, 0.0f, true, 12.0f });

        // ANCIENT OF DECAY (250076). Rotting Breath 1258572: a 120 degree cone, 15 y deep (client data): his tank stands there alone.
        r.avoidFrontal.push_back({ 250076, 17.0f, 60.0f, Who::NonTank, 0.0f, 100.0f, 0.0f, true, 10.0f });

        // TIME-LOST BATTALION. The allies they call die first: they are small, and the raid of the world first video did the same.
        r.priority.push_back({ 8387221, 4 });   // Druid of the Claw
        r.priority.push_back({ 8387222, 4 });   // Treant Sapling
        r.priority.push_back({ 8387223, 4 });   // Dryad
        r.priority.push_back({ 8387224, 4 });   // Archer
        r.priority.push_back({ 8387225, 4 });   // Huntress

        // OLD GLOOMLURKER (250070). The Mist-Forgotten Horror hurts the whole raid every 2 s and heals him: everybody switches to it.
        r.priority.push_back({ 257495, 6 });

        // ANARA CHILLWIND (249787). Singularity 1293989: 25 yd round the middle of her platform for 15 s, a hidden marker stands there.
        r.avoidCreature.push_back({ 8387226, 27.0f, Who::Anyone });

        // COUNCIL OF THORNS. Six Treants 275929 every 33.5 s fall on a random player and live 30 s: they killed seven bots of the cloth and
        // leather in one try (hy_council, 28 Dec 2026).
        r.priority.push_back({ 275929, 4 });
        // Mave's Tranquility 1280634 heals every member for 18000 every 2 s; it is kicked before any other cast.
        r.interruptFirst.push_back(1280634);

        // NYTHUS (250078). Breath of Decay 1315237: a 90 degree cone, 40 y deep, nature damage plus a stacking debuff (client data). Only
        // his tank stands in front of him; bots stood in it and died to it (hy_nythus, 28 Dec 2026).
        r.avoidFrontal.push_back({ 250078, 42.0f, 45.0f, Who::NonTank, 0.0f, 100.0f, 0.0f, true, 10.0f });
        // Crushing Brambles: each held player's bramble (257210) kills them with a 20 s cast unless the raid kills it first.
        r.priority.push_back({ 257210, 7 });
        r.noTank.push_back(257210);

        // THE WILD KING (250079), spider form: a Silken Tomb web (256746) holds a player until it is killed.
        r.priority.push_back({ 256746, 7 });
        r.noTank.push_back(256746);
    }

    void RegisterBarrowDeeps(RaidRules& r)
    {
        r.name = "The Barrow Deeps";
        r.bosses = { 259867, 259904,                     // Chillhowl, Elder Tangleclaw
                     259902, 271308,                     // Khalith the Dreadspinner and Broodweaver Arrax
                     259866, 259907, 8387025,            // Well of Sorrow, Amethrax, Del'lynar
                     8387023, 8387024, 8387026 };        // Ravus and Darlissa, Sonya

        // ---------------------------------------------------------------------------------------------------------------
        // CHILLHOWL (259867). Stalagmite Upheaval 1302987 every 9-12 s marks one player with 1310274; when the mark runs out a stalagmite
        // lands where that player stands then, 1305105, frost to everyone within 5 y (classic_spell_chillhowl_stalagmite_upheaval). The
        // marked one walks off its spot, clear of the raid, and nobody walks onto it. The tank is marked too: it steps out and he follows.
        // Run 5 (raids-early-1210 bot raid, 12-14): with the raid in one heap, one landing hit 8 of 9 bots for 1.8-2.1k at once.
        r.carrierRun.push_back({ 1310274, 8.0f, Who::Anyone });
        r.avoidCarrier.push_back({ 1310274, 6.5f, Who::Anyone });
        // Snowlder Toss 1302770 at a random target (SmartAI target 5), its landing 1302846 knocks back and hurts everyone within 5 y of the
        // spot (client SpellEffect: radius index 8); Furious Smash 1304936 on his victim reached 6 raiders in run 5 (radius not in the data we
        // hold: INFERRED wide). The ranged and the healers spread and keep off him, so the throw and the smash take one each.
        r.spread.push_back({ 259867, 7.0f, Who::Ranged });
        r.spread.push_back({ 259867, 7.0f, Who::Healer });
        r.avoidEnemy.push_back({ 259867, 12.0f, Who::Ranged });
        r.avoidEnemy.push_back({ 259867, 12.0f, Who::Healer });

        // ---------------------------------------------------------------------------------------------------------------
        // KHALITH (259902) and Broodweaver Arrax (271308): Coiled Gallows wraps a player in a web 264331 that the raid kills to free them.
        r.priority.push_back({ 264331, 4 });
    }

} // namespace Playerbot::Raid
