-- Rathiril Sunlance 251903, Shen'dar (Discord 12-19 DapperTetu, row 911: "he always sits in the air"). Live gives him the chair-sit
-- idle 1037 (2026_11_11_10), but his spawn stood 5.8 yards from Rathiril's Chair (object 577157, spawn 21100478), so in game he sat
-- on bare floor in front of an empty chair (PC screenshot 12-21). He now sits in his chair: the chair's spot, height and facing.
-- INFERRED: no live data holds his position; the chair carries his name and his live idle is the chair sit.
UPDATE `creature` SET `position_x`=3232.28, `position_y`=1726.13, `position_z`=827.229, `orientation`=0.435722 WHERE `guid`=21100898 AND `id`=251903;
