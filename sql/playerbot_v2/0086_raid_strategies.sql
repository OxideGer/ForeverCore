-- Migration: 0086_raid_strategies
-- Date:    2026-12-27
-- Purpose: The player's own raid strategies (Bot/Raid/RaidStrategy.h): up to five per account and boss, each with numbered places in the
--          boss room and rules ("group 1 goes to place 1 below 90%").
--            playerbot_v2_strategy         one strategy; active = the one the bots play (at most one per account and boss)
--            playerbot_v2_strategy_place   a place, centre and radius in yards
--            playerbot_v2_strategy_rule    a rule; the numbers of who / trigger_kind / action are the enums of RaidStrategy.h
--          Account 0 is the server's test strategy, played by a raid without a real player (.playerbot scenario).
-- Reverts: yes (DROP TABLE playerbot_v2_strategy, playerbot_v2_strategy_place, playerbot_v2_strategy_rule).

CREATE TABLE IF NOT EXISTS playerbot_v2_strategy (
    owner_account_id INT UNSIGNED     NOT NULL,
    boss_entry       INT UNSIGNED     NOT NULL,
    slot             TINYINT UNSIGNED NOT NULL,
    name             VARCHAR(48)      NOT NULL DEFAULT '',
    active           TINYINT UNSIGNED NOT NULL DEFAULT 0,
    PRIMARY KEY (owner_account_id, boss_entry, slot)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS playerbot_v2_strategy_place (
    owner_account_id INT UNSIGNED     NOT NULL,
    boss_entry       INT UNSIGNED     NOT NULL,
    slot             TINYINT UNSIGNED NOT NULL,
    place            TINYINT UNSIGNED NOT NULL,
    x                FLOAT            NOT NULL,
    y                FLOAT            NOT NULL,
    z                FLOAT            NOT NULL,
    radius           FLOAT            NOT NULL DEFAULT 5,
    PRIMARY KEY (owner_account_id, boss_entry, slot, place)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS playerbot_v2_strategy_rule (
    owner_account_id INT UNSIGNED     NOT NULL,
    boss_entry       INT UNSIGNED     NOT NULL,
    slot             TINYINT UNSIGNED NOT NULL,
    rule             TINYINT UNSIGNED NOT NULL,
    enabled          TINYINT UNSIGNED NOT NULL DEFAULT 1,
    phase            TINYINT UNSIGNED NOT NULL DEFAULT 0,
    trigger_kind     TINYINT UNSIGNED NOT NULL DEFAULT 0,
    trigger_value    INT UNSIGNED     NOT NULL DEFAULT 0,
    who              TINYINT UNSIGNED NOT NULL DEFAULT 0,
    raid_group       TINYINT UNSIGNED NOT NULL DEFAULT 0,
    action           TINYINT UNSIGNED NOT NULL DEFAULT 0,
    place            TINYINT UNSIGNED NOT NULL DEFAULT 0,
    PRIMARY KEY (owner_account_id, boss_entry, slot, rule)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO playerbot_v2_schema_version (version, sha256) VALUES
    (86, REPEAT('0', 64))
ON DUPLICATE KEY UPDATE applied_at = CURRENT_TIMESTAMP;
