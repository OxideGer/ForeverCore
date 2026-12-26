-- Migration: 0085_bot_look_and_guild_orders
-- Date:    2026-12-25
-- Purpose: playerbot_v2_bot_look: a companion's fixed look (Session/BotWardrobe.cpp), one item look per equipment slot. The worn items
--          are never changed; the look is put on again at every login.
--          playerbot_v2_guild_order: the running guild orders (Fleet/GuildOrders.cpp), so an order goes on after a restart.
--            away     1 = the bot left the player's group for it and comes back when it ends
--            taken_at unix time it was taken; one older than 7 days is not taken up again
--          playerbot_v2_guild_order_log: what the player reads in the panel's order log.
-- Reverts: yes (DROP TABLE playerbot_v2_bot_look, playerbot_v2_guild_order, playerbot_v2_guild_order_log).

CREATE TABLE IF NOT EXISTS playerbot_v2_bot_look (
    bot_guid   BIGINT UNSIGNED  NOT NULL,
    slot       TINYINT UNSIGNED NOT NULL,
    item_entry INT UNSIGNED     NOT NULL,
    PRIMARY KEY (bot_guid, slot)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS playerbot_v2_guild_order (
    bot_guid    BIGINT UNSIGNED  NOT NULL,
    player_guid BIGINT UNSIGNED  NOT NULL,
    item_entry  INT UNSIGNED     NOT NULL,
    want        INT UNSIGNED     NOT NULL,
    away        TINYINT UNSIGNED NOT NULL DEFAULT 0,
    taken_at    BIGINT UNSIGNED  NOT NULL DEFAULT 0,
    PRIMARY KEY (bot_guid)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS playerbot_v2_guild_order_log (
    id          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    at          BIGINT UNSIGNED NOT NULL,
    player_guid BIGINT UNSIGNED NOT NULL,
    bot_guid    BIGINT UNSIGNED NOT NULL,
    bot_name    VARCHAR(48)     NOT NULL DEFAULT '',
    event       VARCHAR(16)     NOT NULL,
    item_entry  INT UNSIGNED    NOT NULL DEFAULT 0,
    have        INT UNSIGNED    NOT NULL DEFAULT 0,
    want        INT UNSIGNED    NOT NULL DEFAULT 0,
    detail      VARCHAR(160)    NOT NULL DEFAULT '',
    PRIMARY KEY (id),
    KEY idx_player (player_guid, id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO playerbot_v2_schema_version (version, sha256) VALUES
    (85, REPEAT('0', 64))
ON DUPLICATE KEY UPDATE applied_at = CURRENT_TIMESTAMP;
