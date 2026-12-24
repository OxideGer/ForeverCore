# This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.

# Undermine Exchange - The Auction House Bot: keeps the auction houses stocked and buys what players sell. Works with PlayerbotV2, with TortoiseBots and
# without bots. Built by default, does nothing until AuctionHouseBot.Seller.Enabled or AuctionHouseBot.Buyer.Enabled is set.

option(BUILD_AUCTION_HOUSE_BOT "Build the Auction House Bot module (seller and buyer for the auction houses)" 1)
if(NOT BUILD_AUCTION_HOUSE_BOT)
  return()
endif()

add_library(auction-house-bot STATIC)
CollectAndAddSourceFiles(auction-house-bot ${CMAKE_CURRENT_SOURCE_DIR}
  EXCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/conf)
target_link_libraries(auction-house-bot
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)
# Which bot platform is built too. Generator expressions, so the order in which the modules are read does not matter.
target_compile_definitions(auction-house-bot PRIVATE
  $<$<TARGET_EXISTS:playerbot-v2>:AHBOT_WITH_PLAYERBOT_V2>
  $<$<TARGET_EXISTS:tortoisebots>:AHBOT_WITH_TORTOISEBOTS>)
set_target_properties(auction-house-bot PROPERTIES FOLDER "server")

trinity_add_module(auction-house-bot AddSC_auction_house_bot
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/auction_house_bot.conf.dist)
