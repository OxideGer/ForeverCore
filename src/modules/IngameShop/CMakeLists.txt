# This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.

# Trade Prince's Treasures - The In-Game Shop: an extended shop for the client's Store window. While it is switched on the core's
# shop steps back by itself. Off by default: build with -DBUILD_INGAME_SHOP=1, then set IngameShop.Enable = 1.

option(BUILD_INGAME_SHOP "Build the In-Game Shop module (the client's Store, paid with shop points, in place of the core's shop)" 0)
if(NOT BUILD_INGAME_SHOP)
  return()
endif()

add_library(ingame-shop STATIC)
CollectAndAddSourceFiles(ingame-shop ${CMAKE_CURRENT_SOURCE_DIR}
  EXCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/conf
  HEADER_VISIBILITY PRIVATE)
target_link_libraries(ingame-shop
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)
set_target_properties(ingame-shop PROPERTIES FOLDER "server")

trinity_add_module(ingame-shop AddSC_ingame_shop
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/ingame_shop.conf.dist)
