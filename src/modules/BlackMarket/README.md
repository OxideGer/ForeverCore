# Booty Bay Backroom - The Black Market

An optional module: an auction house run by the server. It offers rare items, players bid in the open, the highest bid wins,
and the gold leaves the game. The core only passes the client's packets on; without this module the Black Market is closed.

- Build: `-DBUILD_BLACK_MARKET=1` (off by default)
- Settings: `conf/black_market.conf.dist`, copy it to `worldserver.conf.d/black_market.conf` and set `BlackMarket.Enable = 1`
- Database: no changes. It uses the existing tables `blackmarket_template` (world) and `blackmarket_auctions` (characters)

## What it does

- **Stock by itself:** items that really drop on the server, by quality, kind and item level. No table has to be filled.
- **Your own offers:** rows of `blackmarket_template` come first (`chance` = percent for each delivery).
- **Auctioneers:** placed in Booty Bay, Gadgetzan and Everlook, or wherever the settings say. No database spawns.
- **Fair bidding:** the starting bid counts, a late bid extends the auction, and an outbid player gets the gold back by mail.
- **Safe over restarts:** an auction that ends while the server is off is still handed to its winner.
- **Announcements** for deliveries and sales, each with its own switch.

## Commands

| Command | Who | What |
|---|---|---|
| `.blackmarket list` | players, next to a targeted auctioneer | the auctions |
| `.blackmarket bid <number> <gold>` | players, next to a targeted auctioneer | bid |
| `.blackmarket status` | game masters | auctions, stock, next delivery |
| `.blackmarket deliver` | game masters | fill up now |
| `.blackmarket add <item> <gold> [count] [hours]` | game masters | put up one item |
| `.blackmarket sell <number>` | game masters | end now, the high bidder wins |
| `.blackmarket cancel <number>` | game masters | end now, the high bidder gets the gold back |
| `.blackmarket reload` | game masters | read `blackmarket_template` again |

## Coming from the built-in Black Market

`BlackMarket.Enabled` in `worldserver.conf` is gone; the switch is now `BlackMarket.Enable` in the module's file.
`BlackMarket.MaxAuctions` and `BlackMarket.UpdatePeriod` keep their names and meaning. Fixed on the way: winners of auctions that ended
while the server was off lost item and gold, the starting bid was not checked, and an auction could miss its end and never close.
