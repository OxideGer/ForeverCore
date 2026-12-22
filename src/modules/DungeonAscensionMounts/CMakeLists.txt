# This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.

# Dungeon Ascension, mounts: an extension of the Dungeon Ascension module. Rare mounts on high tiers.
# Off by default: build with -DBUILD_DUNGEON_ASCENSION=1 -DBUILD_DUNGEON_ASCENSION_MOUNTS=1, then set
# DungeonAscension.Mounts.Enable = 1.

option(BUILD_DUNGEON_ASCENSION_MOUNTS "Build the rare mounts for the Dungeon Ascension module (needs BUILD_DUNGEON_ASCENSION)" 0)
if(NOT BUILD_DUNGEON_ASCENSION_MOUNTS)
  return()
endif()

if(NOT BUILD_DUNGEON_ASCENSION)
  message(FATAL_ERROR "BUILD_DUNGEON_ASCENSION_MOUNTS extends the Dungeon Ascension module: set BUILD_DUNGEON_ASCENSION=1 too.")
endif()

add_library(dungeon-ascension-mounts STATIC)
CollectAndAddSourceFiles(dungeon-ascension-mounts ${CMAKE_CURRENT_SOURCE_DIR}
  EXCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/conf
  HEADER_VISIBILITY PRIVATE)
target_link_libraries(dungeon-ascension-mounts
  PRIVATE
    trinity-core-interface
  PUBLIC
    dungeon-ascension
    game-interface)
set_target_properties(dungeon-ascension-mounts PROPERTIES FOLDER "server")

trinity_add_module(dungeon-ascension-mounts AddSC_dungeon_ascension_mounts
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/dungeon_ascension_mounts.conf.dist)
