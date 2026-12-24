# This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.

# Booty Bay Backroom - The Black Market: an auction house for rare goods, run by the server.
# Off by default: build with -DBUILD_BLACK_MARKET=1, then set BlackMarket.Enable = 1.

option(BUILD_BLACK_MARKET "Build the Black Market module (server-run auctions for rare items)" 0)
if(NOT BUILD_BLACK_MARKET)
  return()
endif()

add_library(black-market STATIC)
CollectAndAddSourceFiles(black-market ${CMAKE_CURRENT_SOURCE_DIR}
  EXCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/conf
  HEADER_VISIBILITY PRIVATE)
target_link_libraries(black-market
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)
set_target_properties(black-market PROPERTIES FOLDER "server")

trinity_add_module(black-market AddSC_black_market
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/black_market.conf.dist)
