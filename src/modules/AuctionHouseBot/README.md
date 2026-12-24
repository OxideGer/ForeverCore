# Undermine Exchange - The Auction House Bot

An optional module: a seller that keeps the auction houses stocked and a buyer for what players sell. It was part of the core before and
needs no bots. When bots play on the server, it finds out which platform runs them.

- Build: on by default, `-DBUILD_AUCTION_HOUSE_BOT=0` leaves it out
- Settings: `conf/auction_house_bot.conf.dist`. All names are the old ones, values in `worldserver.conf` keep working
- Off until `AuctionHouseBot.Seller.Enabled = 1` or `AuctionHouseBot.Buyer.Enabled = 1` (the PlayerbotV2 defaults set both)
- Commands: `.ahbot status|stats|reload|refresh|add|items|ratio|rebuild`

## Bot platforms

| | PlayerbotV2 | TortoiseBots | no bots |
|---|---|---|---|
| found by `AuctionHouseBot.Platform = "auto"` | yes | yes | yes |
| seller and buyer | yes | yes; its own auction seller stands back while this one is on | yes |
| `AuctionHouseBot.Seller.CountBotListings` (bots' auctions count as stock) | yes | yes | no effect |
| `AuctionHouseBot.Buyer.BotListings = 0` (buy from real players only) | yes | yes | no effect |

`.ahbot status` shows what was found. A bot is known by its session, not by account names, so renamed bot accounts change nothing.
Bots with auctions are remembered in the characters table `auctionhousebot_bot_seller`, which the module makes itself.

Other modules can ask for the market price of an item with `sScriptMgr->GetAuctionMarketPrice(item)`; without this module the answer is 0.
