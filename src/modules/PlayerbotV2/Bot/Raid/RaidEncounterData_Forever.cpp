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
        r.avoidFrontal.push_back({ 249790, 17.0f, 30.0f, Who::OffTank, 0.0f, 100.0f, 0.0f, true, 12.0f });

        // His fight is a mana race: 55 to 60 percent of the raid's damage goes into the Treants, and the healers are dry after 5 to 10 minutes
        // (five tries of 20 bots, 30 Dec 2026). From 20 percent of his health on the raid leaves the Treants and burns him.
        r.selfPlay.push_back({ 249790 });

        // ANCIENT OF DECAY (250076). Rotting Breath 1258572: a 120 degree cone, 15 y deep (client data): his tank stands there alone.
        r.avoidFrontal.push_back({ 250076, 17.0f, 60.0f, Who::NonTank, 0.0f, 100.0f, 0.0f, true, 10.0f });
        r.avoidFrontal.push_back({ 250076, 17.0f, 60.0f, Who::OffTank, 0.0f, 100.0f, 0.0f, true, 10.0f });

        // Each breath also takes 25 percent off the healing its target gets, and it stacks (client data): the clean tank takes him after the
        // second one. Without the swap the main tank fell from 100 to 13 percent under six healers and died at 139 s (30 Dec 2026).
        r.tankSwap.push_back({ 250076, 1258572, 2 });
        // Putrefaction: up to 24 Fungi 274411 a channel, each bursts after a 5 s cast, 8 y round it (Spore Explosion 1315458). They never
        // fight: read as a resting pack they held the off tank and the melee off him (the same pull).
        // The tanks stay: a burst is about 500 damage to them, and the one that holds him would drag him through the raid.
        r.avoidCreature.push_back({ 274411, 9.5f, Who::NonTank });
        // A dispelled Mycosis leaves a mushroom patch, 4 y, 60 s: every step into one is 20 percent more nature damage for the whole fight
        // (Spore-Scarred 1258753). 23 patches in one pull, and the breath hit some for 28000 instead of 6900.
        r.avoidAreaTrigger.push_back({ 250076, 1258772, 5.5f, Who::Anyone });

        // TIME-LOST BATTALION. The allies they call die first: they are small, and the raid of the world first video did the same.
        r.priority.push_back({ 8387221, 4 });   // Druid of the Claw
        r.priority.push_back({ 8387222, 4 });   // Treant Sapling
        r.priority.push_back({ 8387223, 4 });   // Dryad
        r.priority.push_back({ 8387224, 4 });   // Archer
        r.priority.push_back({ 8387225, 4 });   // Huntress
        // Fel Fire 1313148: Chaos Brand leaves a patch under Vaelorian's tank with every tick, 20 s each. Arcane Bloom 1291383: the patch where
        // Astraea's debuff burst. Nobody left them: Fel Fire killed seven of the raid, both tanks among them (30 Dec 2026).
        r.avoidAreaTrigger.push_back({ 250081, 1313148, 4.0f, Who::Anyone });
        // The tank walked out of every new patch and laid 66 of them right through the room; seven died in the trail (30 Dec 2026).
        r.standWithAura.push_back({ 1290793, 1313148 });
        // One of the three fights at a time and calls the next. Astraea, waiting, read as a resting pack: the off tank stood 15 s off Basaltus,
        // who beat three healers dead (30 Dec 2026).
        r.standsBy.insert(r.standsBy.end(), { 250080u, 250081u, 261790u });
        r.avoidAreaTrigger.push_back({ 261790, 1291383, 6.5f, Who::Anyone });
        // Basaltus' boulder 263934 rolls through the raid and hits everybody within 3.5 y for about 2500 (Boulder Toss 1291088): the most frequent death
        // in the bot fights of 30 Dec 2026. The tanks stay with their enemy.
        r.avoidRolling.push_back({ 263934, 5.0f, 40.0f, Who::NonTank });

        // OLD GLOOMLURKER (250070). The Mist-Forgotten Horror hurts the whole raid every 2 s and heals him: everybody switches to it.
        r.priority.push_back({ 257495, 6 });

        // ANARA CHILLWIND (249787). Singularity 1293989: 25 yd round the middle of her platform for 15 s, a hidden marker stands there.
        r.avoidCreature.push_back({ 8387226, 27.0f, Who::Anyone });

        // COUNCIL OF THORNS. Six Treants 275929 every 40 s come out on a random player and stay until they are killed: they killed seven bots of the cloth and
        // leather in one try (hy_council, 28 Dec 2026).
        // Everyone at range burns them, the rogues stay on the council: with the whole raid on them the rogues spent the fight running, with
        // the mages and warlocks alone a wave lived until the next one, and their blows were the most damage on the raid by far (240000 of a
        // 170 s fight, hy_council cou15, 31 Dec 2026).
        r.priority.push_back({ 275929, 4, Who::Ranged });
        r.onlyAttackers.push_back({ 275929, Who::Ranged });
        // But one on a healer is killed at once: in both kills the healers took next to nothing from them, in four lost fights 53000 to
        // 108000 (cou25 to cou31, 31 Dec 2026). The add tank paladin has no taunt.
        // Not those on the melee, not even in a raid without ranged DPS: everybody lived longer, but the bosses fell too slowly and the healers ran
        // dry (4 of 9 won with it, 6 of 6 without, cou43 to cou47, 31 Dec 2026).
        r.peelHealers.push_back({ 275929, 3, 6, 35.0f });
        // Starsong's Moonfire on her tank, about 1800 every 3 s: off before anything else is healed.
        r.dispel.push_back({ 1280468, DispelKind::Magic, true });
        // Mass Insect Swarm on five players, about 1300 every 3 s (skipped when the client data gives it no dispel type).
        r.dispel.push_back({ 1289133, DispelKind::Poison, true });
        // No tank leaves its boss for them: whoever has one stands and fights. Bots ran 28 y to the tank with them, into the bosses' circles,
        // and stopped casting (cou5, 31 Dec 2026).
        r.noTank.push_back(275929);
        // No Banish on them, though they are elementals: a banished one takes no area damage, comes back 30 s later into the next wave, and the
        // warlocks pay for it with their casts (cou18, 31 Dec 2026: 46% without, 66 and 69% with it).
        // Mave's Tranquility 1280634 heals every member for 18000 every 2 s; it is kicked before any other cast.
        r.interruptFirst.push_back(1280634);
        // Her Rejuvenation on a member is magic: a priest strips it.
        r.purge.push_back({ 1280564 });
        // Barkskin 1289128 (75% less damage, 30 s) goes to one of the four every 20 s.
        // Nor on one that stands in Sendariel's Hurricane 1289129: Starsong stood in it for 30 s and the melee waited at its rim, 3000 raid damage
        // a second instead of 30000 (beta, 31 Dec 2026).
        // Starsong first: Baelin ran after a fury at the pull and took the melee east into the Hurricane, twice (beta, 31 Dec 2026).
        // Only until the first Hurricane at 33 s: she stands 40 y from Sendariel, the others 48. New ones hit the whole melee nearly every time they
        // were on her and seldom on Baelin or Mave (21 fights, 31 Dec 2026).
        r.shieldSwitch.push_back({ { 250082, 250083, 250084, 250085 }, 1289128, 250082, 1289143, 1289129, 8.0f, 250083, 95.0f });
        // One pool: a dot on any of the four counts in full.
        r.sharedPool.insert(r.sharedPool.end(), { 250082u, 250083u, 250084u, 250085u });
        // Sendariel (250082) throws Hurricane 1289129 at a random player within 40 y of her, every 49 s, and plants the Treants the same way. In the
        // pile it nearly always fell on the melee: 1.8 of them there in the bot kills, 3.2 in the lost fights (cou33 to cou36, 31 Dec 2026).
        // So she stands alone with the second tank in the east, more than 40 y from everybody but the tanks (the guides put her on her own
        // side of the arena, too), and the other three are fought where Starsong (250083) stands and casts from the pull on.
        r.splitTanks.push_back({ { 250083, 250084, 250085 }, -5068.0f, 5032.0f, 250082, -5020.0f, 5020.0f, 8.0f, -5044.0f, 5026.0f, 1289129, -5011.0f, 5018.0f });
        // The healers 40 y from Sendariel's tank and at the very edge of her reach, 16 y south of the pile: at 9 y a Hurricane on one of them took
        // the melee along (the one loss of six, cou38, 31 Dec 2026).
        r.stand.push_back({ 250082, Who::Caster, -5064.0f, 5009.0f, 1042.2f, 4.0f, false, 0 });
        r.stand.push_back({ 250082, Who::Hunter, -5062.0f, 5048.0f, 1041.9f, 4.0f, false, 0 });
        r.stand.push_back({ 250082, Who::Healer, -5060.0f, 5015.0f, 1042.2f, 3.0f, false, 0 });
        // ELDER MINDEREL (253861). The Restoration of Ala'ro 250073: she starts at a quarter of her health, the adds hit her, and he fights only
        // once she is healed to full. Until then he takes no part, so his Huntresses and adds count too. Four healers, as the world first raid.
        r.healAlly.push_back({ { 253861, 254160, 254161, 270731, 270764, 270765 }, 250073, 4, 253861, { 254160, 254161 } });
        // The two tanks hold them 16 y to each side of Ala'ro (she stands at -5667, 5158), 32 y apart (Strength of the Moon: 15% more damage
        // while the two are within 30 y of each other), so the raid stays in healing range of her.
        // A tank that has both hands one to the other tank.
        r.tankSpot.push_back({ 254161, 254161, 0.0f, 32.0f, true, -5671.0f, 5158.0f, 79.0f, { 254160, 253861 }, 0, 60.0f, 0.0f, 2 });
        r.priority.push_back({ 270764, 6 });   // Druid of the Talon: Debilitate on Ala'ro until he dies, cannot be kicked
        // The Huntresses before the Sentinels: a wave comes every 30 s for as long as they live and takes nearly all the raid's damage. With
        // the Sentinels first Aelandra lived for 490 s, and the healers had 7 percent mana left when he joined in (30 Dec 2026).
        // One after the other: with the same rank the raid's damage was split and both lived to 210 and 270 s.
        r.priority.push_back({ 254161, 5 });   // Huntress Sylandris
        r.priority.push_back({ 254160, 4 });   // Huntress Aelandra
        r.priority.push_back({ 270765, 3 });   // Druid of the Claw
        r.priority.push_back({ 270731, 2 });   // Blackthorne Sentinel
        // Lunar Rage 1306794 at half health of each Huntress: 15 s of hits every second, 12 y round her (client data). It killed twelve of
        // the raid (hy_minderel, 28 Dec 2026). She stands still while she channels it.
        r.avoidEnemyAura.push_back({ 254160, 1306794, 15.0f, Who::Anyone, true });
        r.avoidEnemyAura.push_back({ 254161, 1306794, 15.0f, Who::Anyone, true });

        // TRACKER STILLWIND (250074). Freezing Trap 8387110 goes off when somebody comes within 2.5 y of it: 2000 damage, a 6 s stun and a patch of
        // ice for 30 s. Left alone it is gone after 60 s.
        r.avoidCreature.push_back({ 8387110, 5.0f, Who::Anyone });
        // Howling Wind 1285990 leaves four whirlwinds (area trigger of 1286358) for 10 s: whoever touches one is hit and slowed by 80 percent.
        r.avoidAreaTrigger.push_back({ 250074, 1286358, 6.0f, Who::Anyone });
        // Multi-Shot 1289053 is a cone at a random player, up to 120 hits in one try (hy_stillwind, 30 Dec 2026).
        r.spread.push_back({ 250074, 8.0f, Who::Ranged });
        r.spread.push_back({ 250074, 8.0f, Who::Healer });
        // Burning Blade 1294269 (3000 fire damage, every 6 s in his fiery phase) hits everybody within 5 y of his victim: more than half of its hits went to
        // the second tank, the melee, pets and healers (three runs of hy_stillwind, 30 Dec 2026). Only the tank that holds him stands in front.
        r.avoidFrontal.push_back({ 250074, 12.0f, 90.0f, Who::NonTank, 0.0f, 100.0f, 0.0f, true, 8.0f });
        r.avoidFrontal.push_back({ 250074, 12.0f, 90.0f, Who::OffTank, 0.0f, 100.0f, 0.0f, true, 8.0f });
        // The wind pushes the tank on top of him, and the melee behind him stand within those 5 y again.
        r.tankGap.push_back({ 250074, 3.0f, 4.5f });
        // Chilling Blade 1294273: his blows in the frosted phase stack it on the tank (414 frost damage every 2 s a stack, 15 s, no dispel). It never
        // ran out on a tank that kept him: 3312 a tick at eight stacks, the end of the tank in most runs. The clean tank takes him at four.
        r.tankSwap.push_back({ 250074, 1294273, 4 });
        // The second tank waits behind him: on the beta it stood 11 y off at the edge of the cone, never hit him, dropped out of the fight, walked 68 y
        // back to its owner and took him over at 80 s (30 Dec 2026).
        r.standBehind.push_back({ 250074, Who::OffTank, 2.5f, 6.0f, 60.0f });
        // Biting Chill 1289375 ticks on everybody all fight and Chilling Blade is frost too. The healers keep the potion cooldown for mana: they are
        // dry after four minutes and the raid dies then (hy_stillwind st4: 19 of 20 alive at 240 s, wiped at 7 and 4 percent).
        r.resistPotion.push_back({ 250074, 13456, Who::NonHealer });

        // SYLVESTRIS AND STORMWRAITH (257638, 250071). Ruination 1272973 is a curse on 8 players: after 10 s it takes about 10000 health
        // from each (client data; DBM: priority dispel). Left alone it killed five of the raid (hy_sylvestris, 28 Dec 2026). Rupture 1272982
        // is his 60 degree cone, Lightning Aura 1307008 hurts everybody within 10 y of him every 2 s.
        r.dispel.push_back({ 1272973, DispelKind::Curse, true });
        r.avoidFrontal.push_back({ 250071, 12.0f, 30.0f, Who::NonTank, 0.0f, 100.0f, 0.0f, true, 10.0f });
        // Rain of Arrows 1272594, 6 y at a random player. The step "toward the tank" picked another goal each time and kept the casters in it:
        // 8 of 21 deaths in one pull (30 Dec 2026).
        r.avoidAreaTrigger.push_back({ 257638, 1272594, 8.0f, Who::NonTank });
        r.avoidEnemy.push_back({ 250071, 16.0f, Who::Ranged });
        r.avoidEnemy.push_back({ 250071, 16.0f, Who::Healer });

        // NYTHUS (250078). Breath of Decay 1315237: a 90 degree cone, 40 y deep, nature damage plus a stacking debuff (client data). Only
        // his tank stands in front of him; bots stood in it and died to it (hy_nythus, 28 Dec 2026).
        r.avoidFrontal.push_back({ 250078, 42.0f, 45.0f, Who::NonTank, 0.0f, 100.0f, 0.0f, true, 3.0f });
        // The debuff makes the next breath hit 60 percent harder and runs 30 s, the breath comes every 17 s: the clean tank takes him after
        // each one, and the tank that does not hold him stands clear of the cone.
        r.avoidFrontal.push_back({ 250078, 42.0f, 45.0f, Who::OffTank, 0.0f, 100.0f, 0.0f, true, 10.0f });
        r.tankSwap.push_back({ 250078, 1315237, 1 });
        // He is rooted, so whoever holds him stands on one spot, away from the raid's side of the platform. Without it the tank that
        // took over from the flank turned the breath onto twelve of the raid.
        // The place needs sight for the healers: from (-5031, 5058) only 41 percent of the platform sees the tank, from here 95 percent
        // (measured on the server, 31 Dec 2026). The main tank died within 40 s with the healers at full mana.
        r.tankSpot.push_back({ 250078, 250078, 0.0f, 3.0f, true, -5033.0f, 5054.0f, 0.0f });
        // Emerald Lightning 1270262 jumps to 20 players, each jump 20 percent harder (client data). A jump reaches 10 y plus both combat
        // reaches, 13 y. With 10 y between them it killed nine (hy_nythus, 28 Dec 2026).
        // It is thrown at the player farthest from him. So the guides stack the raid on one side of him, the tank on the other, and leave a bait
        // or two out alone: the brambles then grow side by side in the pile and nobody walks to them (method.gg, warcrafttavern.com, Dec 2026).
        // With everybody 13 y apart a wave took 20 s and more to kill, the held ones died, and three tries ended at 58 to 65 percent. The bait
        // is a healer, so that a raid without ranged damage has one too.
        r.stand.push_back({ 250078, Who::Healer, -5072.0f, 5040.0f, 1041.7f, 3.0f, false, 0, 100.0f, 0.0f, 3 });
        r.stand.push_back({ 250078, Who::Healer, -5065.0f, 5052.0f, 1041.7f, 3.0f, false, 0, 100.0f, 0.0f, 4 });
        r.stand.push_back({ 250078, Who::Ranged, -5065.0f, 5052.0f, 1041.7f, 3.0f, false, 0 });
        r.stand.push_back({ 250078, Who::Melee, -5063.0f, 5051.5f, 1041.7f, 4.0f, false, 0 });
        // The tank that waits stands between the two, straight south of him: outside the breath that goes at the tank spot, and when it taunts
        // from there the breath still passes the pile. Waiting in the pile it turned the breath on the pile with every swap: up to nine DPS
        // hit at once, the others ran from the cone, and the brambles lived 30 s.
        r.stand.push_back({ 250078, Who::Tank, -5047.5f, 5048.0f, 1041.7f, 2.0f, false, 0, 100.0f, 0.0f, 0, 0, 0.0f, false, 0.0f, true });
        // Crushing Brambles: each held player's bramble (257210) kills them with a 20 s cast unless the raid kills it first.
        r.priority.push_back({ 257210, 7 });
        r.noTank.push_back(257210);
        r.splitHeld.push_back({ 257210 });

        // KATHRIS THE HAUNTED (250077). Soul Rip 1269555 / 1286298 / 1286299 marks 5, 8, then 10 players for 5 s: each second it hurts
        // everybody within 5 y, and at the end it takes 30 percent of their health from everybody within 5 y (client data). Marked bots that
        // stood together killed nine of the raid in one second (hy_kathris, 28 Dec 2026).
        r.carrierRun.push_back({ 1269555, 8.0f, Who::NonTank });
        r.carrierRun.push_back({ 1286298, 8.0f, Who::NonTank });
        r.carrierRun.push_back({ 1286299, 8.0f, Who::NonTank });
        r.spread.push_back({ 250077, 7.0f, Who::Ranged });
        r.spread.push_back({ 250077, 7.0f, Who::Healer });
        // Shadow Vent 1289431: a dark patch at a random player, 4 y, there until she is dead. No rule named it, and the raid walked into six of them
        // 24 times in two minutes (beta, 31 Dec 2026).
        r.avoidAreaTrigger.push_back({ 250077, 1289431, 5.5f, Who::Anyone });
        // Shrouding Bolt 1269404 comes every 8 to 12 s and doubles the next one on its target for 15 s: 11000, then 22000 on a tank with 14600
        // health. It also jumps to two more within 10 y for 40 percent. All three tank deaths of that try. The clean tank takes her after
        // each bolt, the other one waits out of the jump's reach and walks up 3.5 s before its own debuff ends.
        r.tankSwap.push_back({ 250077, 1269404, 1, 0, false, 3500 });
        r.avoidEnemy.push_back({ 250077, 18.0f, Who::OffTank });
        // The melee stand on her far side, out of the jump's reach: beside the tank each jump doubled the next, 14000 on a rogue.
        r.standBehind.push_back({ 250077, Who::Melee, 4.0f, 8.5f, 60.0f });
        // Tortured Mind 1289435 is a curse on seven players: whoever still has it after 12 s fights for her for 15 s.
        r.dispel.push_back({ 1289435, DispelKind::Curse, true });

        // THE WILD KING (250079), spider form: a Silken Tomb web (256746) holds a player until it is killed.
        r.priority.push_back({ 256746, 7 });
        r.noTank.push_back(256746);
        // Five webs at a time. One on the tank that waits beside the holding one was the focus of the whole raid, but the chain's circle closes
        // the way to it: twelve ran there and back for 30 s at a tenth of their damage while three healers hung in theirs (28 percent left,
        // 1 Jan 2027). The waiting tanks free whoever is near them, the damage dealers split up over the webs they can get to, healers first.
        r.idleTankAdds.push_back({ 250079, 256746, 30.0f, 13.05f, { 1268826, 1269150 } });
        r.splitHeld.push_back({ 256746, 4.0f, 15.0f, true });
        // Chain Lightning 1269904 jumps to 15 players, each jump 30 percent harder (client data). A jump reaches 10 y plus both combat
        // reaches, 13 y: with 10 y between them it ran through the ranged into the melee and killed eight (hy_wildking, 28 Dec 2026).
        r.spread.push_back({ 250079, 14.0f, Who::Ranged, 100.0f, 45.01f });
        r.spread.push_back({ 250079, 14.0f, Who::Healer, 100.0f, 45.01f });
        r.spread.push_back({ 250079, 8.0f, Who::Ranged, 45.0f, 0.0f });
        r.spread.push_back({ 250079, 8.0f, Who::Healer, 45.0f, 0.0f });
        r.avoidEnemy.push_back({ 250079, 22.0f, Who::Ranged, 100.0f, 45.01f });
        r.avoidEnemy.push_back({ 250079, 22.0f, Who::Healer, 100.0f, 45.01f });
        // Wild Spirits 256654 run at one player and explode (1269508, 10 y): killed on the way. Dire Laceration 1269603 (bleed, half the
        // healing, 30 s) stacks on the tank. Malignancy 1269624 is a poison.
        // Melee that ran after them stood in the blast together: the ranged shoot them, the player they run at goes to meet them alone
        // (wk7: 87 hits of 3300 in one fight, seven dead at once).
        // One on its way to a tank goes off beside the boss, 14 hit (wk18): everybody on it once it is near him. Any other is hit as it passes him
        // (mobalytics.gg: the spirits are led through the boss, the melee take them there).
        r.priority.push_back({ 256654, 8, Who::Melee, 250079, 100.0f, 0.0f, 14.0f, true });
        r.priority.push_back({ 256654, 6, Who::Melee, 250079, 100.0f, 0.0f, 9.0f });
        r.priority.push_back({ 256654, 5, Who::Ranged });
        r.priority.push_back({ 256654, -1 });
        // Met in the middle of the melee it hit up to 13 (wk11): led to a place where nobody else stands within the blast.
        // Measured (wk22): it goes off 8.5 y from its target, middle to middle, and hits up to 14 y from there (both with the combat reach).
        r.meetRunner.push_back({ 256654, Who::Anyone, 14.5f, 8.5f });
        r.noTank.push_back(256654);
        // Taken over from the side he turned round, and the chain 0 to 2 s later ran over the second tank into the melee (wk12, all three fights).
        r.tankSwap.push_back({ 250079, 1269603, 1, 0, false, 0, 15.0f, 3 });
        // Savage Slam: he charges a player, casts 1269868 for 3 s and stuns everybody within 15 y. Everybody leaves, the tanks too.
        r.avoidEnemyAura.push_back({ 250079, 1269868, 17.0f, Who::Anyone, true });
        // Chain Lightning starts at his tank (method.gg, 20 Dec 2026). The melee stand behind him, and while he casts it nobody is within a
        // jump of the tank: the eighth jump killed the melee with 20,000 to 117,000 (hy_wildking, 31 Dec 2026).
        // A jump reaches 13 y between two players (10 y and both hit boxes) and melee range on him is 6.9 y: only the edge of it on both sides,
        // exactly opposite, is out of the chain. The tanks that wait stand off to the side, or they are the bridge.
        {
            StandBehind melee{ 250079, Who::Melee, 6.55f, 6.72f, 17.0f };
            melee.stepMs = 1000;
            melee.circleMargin = 0.2f;
            melee.freeForAdds = true;   // wk9: called back every second from the webs, 25 s without damage on web or boss
            r.standBehind.push_back(melee);
            // Healers and ranged on the melee's side, a jump behind them: a web on one of them behind the tank cannot be reached without
            // crossing the chain, and one behind the melee is a few steps away (wk15).
            r.standBehind.push_back({ 250079, Who::Healer, 23.0f, 31.0f, 75.0f, 100.0f, 45.01f });
            r.standBehind.push_back({ 250079, Who::Ranged, 23.0f, 31.0f, 75.0f, 100.0f, 45.01f });
            // In Wild Form the pools lie 18 to 30 y from him (measured, wk18; talentsforever.com says 30): inside that ring, no slam comes any more.
            r.standBehind.push_back({ 250079, Who::Healer, 14.0f, 19.0f, 80.0f, 45.0f, 0.0f });
            r.standBehind.push_back({ 250079, Who::Ranged, 14.0f, 19.0f, 80.0f, 45.0f, 0.0f });
            // Waiting tanks: on the holding tank's line, a jump behind it, so he keeps facing the same way when they take over.
            StandBehind waiting{ 250079, Who::OffTank, 22.0f, 25.0f, 10.0f };
            waiting.front = true;
            waiting.stepMs = 1000;   // the one that just gave him away is the bridge to the melee until it has left (wk11)
            r.standBehind.push_back(waiting);
        }
        // As long as he can cast it (lizard, Wild Form) the ground a jump round the tank is closed to everybody else. Leaving it only for the
        // cast was too late: it is instant and comes right after a swap or a slam, when nobody stands right (wk6: 6 to 15 hit, eight dead).
        r.avoidEnemyAura.push_back({ 250079, 1268826, 13.05f, Who::NonTank, false, true });
        r.avoidEnemyAura.push_back({ 250079, 1269150, 13.05f, Who::NonTank, false, true });
        // Fought in the middle of the platform (every guide): it reaches from x -4840 to -4747 and y 14226 to 14322, he starts at its southern edge.
        r.tankGap.push_back({ 250079, 6.6f, 6.75f, 1269525, 6.6f, 12.0f, -4793.0f, 14274.0f, 16000 });
        // Assimilation, three pools at a time in Wild Form: without the rule the general step-out sent the melee toward the tank, into the
        // chain, and from 36 percent on they hardly reached him any more (wk11: 1 percent in 30 s).
        r.avoidAreaTrigger.push_back({ 250079, 1269525, 6.6f, Who::Anyone });
        // The next chain follows the slam at once, while tank and melee still stand together at the edge of the circle: they part during
        // the 3 s cast (wk3: 9 dead 15 to 21 y from him).
        r.avoidEnemyAura.push_back({ 250079, 1269868, 20.0f, Who::NonTank, false, true });
        r.avoidEnemyAura.push_back({ 250079, 1269904, 15.0f, Who::NonTank, false, true });
        r.avoidEnemyAura.push_back({ 250079, 1269904, 15.0f, Who::Tank, false, true });
        r.dispel.push_back({ 1269624, DispelKind::Poison });
        // At 45 percent he casts Wild Form for 15 s, immune under Kingly Conviction 1294510: on the beta the raid hit him all the same and
        // the healers ended the fight at 0 percent mana (1 Jan 2027).
        r.immunePause.push_back({ 250079, 1294510 });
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
