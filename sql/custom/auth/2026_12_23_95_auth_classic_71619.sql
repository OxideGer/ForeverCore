-- WoW Forever client 1.60.1.71619 (Battle.net update seen 22 December 2026, live hotfixes rewritten for it the same night).
-- Public data for 71619 shows no table layout change against 71542 (the table definitions list 71619 on the same layout as 71542 for
-- every table) and no spell, item or table change: the 7103 hotfix pushes carry over from 71542. So 71619 gets what 71542 gets.
-- Realm 70 stays on gamebuild 70707. A 71619 client sees and joins it when bnetserver.conf and worldserver.conf have 71619 in
-- Realm.AlsoAcceptBuilds (the repack's start script writes it from repack\client-builds.txt); this row lets bnetserver and worldserver
-- accept that client. 71619 clients get the 70790 numbering (Classic.Build70790.FirstBuild = 70790 covers every later build) until a
-- 71619 change is known.
-- No auth key is known for 71619: keep Network.SkipBuildAuthKeyCheck = 1 in worldserver.conf.
-- Every older build stays accepted. bnetserver and worldserver read build_info only at startup: restart both once after this update.
-- Safe to run again.
DELETE FROM `build_info` WHERE `build`=71619;
INSERT INTO `build_info` (`build`,`majorVersion`,`minorVersion`,`bugfixVersion`,`hotfixVersion`) VALUES
(71619,1,60,1,NULL);
