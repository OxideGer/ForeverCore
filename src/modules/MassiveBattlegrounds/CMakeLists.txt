# This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.

# Massive Battlegrounds: up to 40 players per team in Warsong Gulch and Arathi Basin.
# Off by default: build with -DBUILD_MASSIVE_BATTLEGROUNDS=1, then set MassiveBattlegrounds.Enable = 1.

option(BUILD_MASSIVE_BATTLEGROUNDS "Build the Massive Battlegrounds module (up to 40 players per team)" 0)
if(NOT BUILD_MASSIVE_BATTLEGROUNDS)
  return()
endif()

add_library(massive-battlegrounds STATIC)
CollectAndAddSourceFiles(massive-battlegrounds ${CMAKE_CURRENT_SOURCE_DIR}
  EXCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/conf
  HEADER_VISIBILITY PRIVATE)
target_link_libraries(massive-battlegrounds
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)
set_target_properties(massive-battlegrounds PROPERTIES FOLDER "server")

trinity_add_module(massive-battlegrounds AddSC_massive_battlegrounds
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/massive_battlegrounds.conf.dist)
