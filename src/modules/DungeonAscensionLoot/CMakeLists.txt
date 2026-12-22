# This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.

# Dungeon Ascension, extra loot: an extension of the Dungeon Ascension module. Bigger groups and higher tiers find more.
# Off by default: build with -DBUILD_DUNGEON_ASCENSION=1 -DBUILD_DUNGEON_ASCENSION_LOOT=1, then set
# DungeonAscension.Loot.Enable = 1.

option(BUILD_DUNGEON_ASCENSION_LOOT "Build the extra loot for the Dungeon Ascension module (needs BUILD_DUNGEON_ASCENSION)" 0)
if(NOT BUILD_DUNGEON_ASCENSION_LOOT)
  return()
endif()

if(NOT BUILD_DUNGEON_ASCENSION)
  message(FATAL_ERROR "BUILD_DUNGEON_ASCENSION_LOOT extends the Dungeon Ascension module: set BUILD_DUNGEON_ASCENSION=1 too.")
endif()

add_library(dungeon-ascension-loot STATIC)
CollectAndAddSourceFiles(dungeon-ascension-loot ${CMAKE_CURRENT_SOURCE_DIR}
  EXCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/conf
  HEADER_VISIBILITY PRIVATE)
target_link_libraries(dungeon-ascension-loot
  PRIVATE
    trinity-core-interface
  PUBLIC
    dungeon-ascension
    game-interface)
set_target_properties(dungeon-ascension-loot PROPERTIES FOLDER "server")

trinity_add_module(dungeon-ascension-loot AddSC_dungeon_ascension_loot
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/dungeon_ascension_loot.conf.dist)
