# This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.

# Dungeon Ascension: six difficulty tiers for dungeons. The number of members sets the lowest tier, the leader may raise it.
# Off by default: build with -DBUILD_DUNGEON_ASCENSION=1, then set
# DungeonAscension.Enable = 1.

option(BUILD_DUNGEON_ASCENSION "Build the Dungeon Ascension module (dungeon difficulty tiers by group size)" 0)
if(NOT BUILD_DUNGEON_ASCENSION)
  return()
endif()

add_library(dungeon-ascension STATIC)
CollectAndAddSourceFiles(dungeon-ascension ${CMAKE_CURRENT_SOURCE_DIR}
  EXCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/conf
  HEADER_VISIBILITY PRIVATE)
target_link_libraries(dungeon-ascension
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)
set_target_properties(dungeon-ascension PROPERTIES FOLDER "server")

trinity_add_module(dungeon-ascension AddSC_dungeon_ascension
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/dungeon_ascension.conf.dist)
