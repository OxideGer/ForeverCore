-- GM commands that no account could use: their permissions were missing from rbac_permissions (the
-- commands name them), so even an administrator got "no such command". Linked like their neighbours (group, character deleted,
-- reload all): administrator commands (196).
DELETE FROM `rbac_linked_permissions` WHERE `linkedId` IN (278,281,282,622,861,862,863,864);
DELETE FROM `rbac_permissions` WHERE `id` IN (278,281,282,622,861,862,863,864);
INSERT INTO `rbac_permissions` (`id`,`name`) VALUES
(278,'Command: character deleted delete'),
(281,'Command: character deleted old'),
(282,'Command: character erase'),
(622,'Command: reload all spell'),
(861,'Command: group set'),
(862,'Command: group set assistant'),
(863,'Command: group set maintank'),
(864,'Command: group set mainassist');
INSERT INTO `rbac_linked_permissions` (`id`,`linkedId`) VALUES
(196,278),(196,281),(196,282),(196,622),
(196,861),(196,862),(196,863),(196,864);
