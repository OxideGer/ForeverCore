-- Hyjal Summit (raid 2981): the bosses wear their live models at their live size. Most stood there with a stand-in model at size 1
-- (Gharalis 250075: a naga at 1.0, live 138177 at 5.0).
-- Source: EG Link creature_details, build 71619 (data from Efficient Games, https://efficient.games, CC BY 4.0). Every display is in the client.
-- Bounding radius and combat reach grow with the size in the core. creature_model_info: the client's most common values for the same model,
-- brought to the display's own scale; INFERRED for 136071 (keeps Bandalar's old reach of 4.5 yd), 138177 and 140148 (no other display of
-- these models has values: 0.5 / 1.5). 136166 (Basaltus) and 142976 (Astraea) had the values of much larger displays: at the live
-- size Basaltus would reach 22.5 yd. Safe to run again.
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (136065,136071,136166,136167,137771,138023,138177,140148,142976);
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(136065,0.306,1.5,0,0),
(136071,0.6,1.8,0,0),
(136166,2.3683,2,0,0),
(136167,0.389,1.5,0,0),
(137771,3.6049,2.5,0,0),
(138023,0.389,1.5,0,0),
(138177,0.5,1.5,0,0),
(140148,0.5,1.5,0,0),
(142976,1.0601,1.1,0,0);
UPDATE `creature_template_model` SET `CreatureDisplayID` = 136065, `DisplayScale` = 1.75 WHERE `CreatureID` = 249787 AND `Idx` = 0; -- Anara Chillwind
UPDATE `creature_template_model` SET `CreatureDisplayID` = 136071, `DisplayScale` = 2.5 WHERE `CreatureID` = 249790 AND `Idx` = 0; -- Bandalar
UPDATE `creature_template_model` SET `CreatureDisplayID` = 140148, `DisplayScale` = 1 WHERE `CreatureID` = 250070 AND `Idx` = 0; -- Old Gloomlurker
UPDATE `creature_template_model` SET `CreatureDisplayID` = 136173, `DisplayScale` = 5 WHERE `CreatureID` = 250073 AND `Idx` = 0; -- Ala'ro
UPDATE `creature_template_model` SET `CreatureDisplayID` = 136167, `DisplayScale` = 1.8 WHERE `CreatureID` = 250074 AND `Idx` = 0; -- Tracker Stillwind
UPDATE `creature_template_model` SET `CreatureDisplayID` = 138177, `DisplayScale` = 5 WHERE `CreatureID` = 250075 AND `Idx` = 0; -- Gharalis the Abyssal
UPDATE `creature_template_model` SET `CreatureDisplayID` = 137771, `DisplayScale` = 2 WHERE `CreatureID` = 250076 AND `Idx` = 0; -- Ancient of Decay
UPDATE `creature_template_model` SET `CreatureDisplayID` = 136184, `DisplayScale` = 2 WHERE `CreatureID` = 250077 AND `Idx` = 0; -- Kathris the Haunted
UPDATE `creature_template_model` SET `CreatureDisplayID` = 136172, `DisplayScale` = 2.25 WHERE `CreatureID` = 250079 AND `Idx` = 0; -- Valdrus Blackthorne
UPDATE `creature_template_model` SET `CreatureDisplayID` = 136166, `DisplayScale` = 3 WHERE `CreatureID` = 250080 AND `Idx` = 0; -- Basaltus
UPDATE `creature_template_model` SET `CreatureDisplayID` = 136165, `DisplayScale` = 2 WHERE `CreatureID` = 250081 AND `Idx` = 0; -- Vaelorian
UPDATE `creature_template_model` SET `CreatureDisplayID` = 138023, `DisplayScale` = 1.7 WHERE `CreatureID` = 253861 AND `Idx` = 0; -- Elder Minderel
UPDATE `creature_template_model` SET `CreatureDisplayID` = 136184, `DisplayScale` = 3 WHERE `CreatureID` = 254472 AND `Idx` = 0; -- Kathris (spirit)
UPDATE `creature_template_model` SET `CreatureDisplayID` = 142976, `DisplayScale` = 5 WHERE `CreatureID` = 261790 AND `Idx` = 0; -- Astraea
