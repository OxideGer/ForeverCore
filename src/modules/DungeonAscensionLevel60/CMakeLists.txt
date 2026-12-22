# This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.

# Dungeon Ascension, level 60: an extension of the Dungeon Ascension module. Every dungeon can be played at level 60.
# Off by default: build with -DBUILD_DUNGEON_ASCENSION=1 -DBUILD_DUNGEON_ASCENSION_LEVEL60=1, then set
# DungeonAscension.Level60.Enable = 1.

option(BUILD_DUNGEON_ASCENSION_LEVEL60 "Build the level 60 mode for the Dungeon Ascension module (needs BUILD_DUNGEON_ASCENSION)" 0)
if(NOT BUILD_DUNGEON_ASCENSION_LEVEL60)
  return()
endif()

if(NOT BUILD_DUNGEON_ASCENSION)
  message(FATAL_ERROR "BUILD_DUNGEON_ASCENSION_LEVEL60 extends the Dungeon Ascension module: set BUILD_DUNGEON_ASCENSION=1 too.")
endif()

add_library(dungeon-ascension-level60 STATIC)
CollectAndAddSourceFiles(dungeon-ascension-level60 ${CMAKE_CURRENT_SOURCE_DIR}
  EXCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/conf
  HEADER_VISIBILITY PRIVATE)
target_link_libraries(dungeon-ascension-level60
  PRIVATE
    trinity-core-interface
  PUBLIC
    dungeon-ascension
    game-interface)
set_target_properties(dungeon-ascension-level60 PROPERTIES FOLDER "server")

trinity_add_module(dungeon-ascension-level60 AddSC_dungeon_ascension_level60
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/dungeon_ascension_level60.conf.dist)
