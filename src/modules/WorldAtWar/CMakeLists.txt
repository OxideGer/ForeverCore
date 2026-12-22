# This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.

# World at War: world bots roam in groups, fight the other faction and wage raid wars. Off by default: build with
# -DBUILD_WORLD_AT_WAR=1, then set WorldAtWar.Enable = 1.

option(BUILD_WORLD_AT_WAR "Build the World at War module (bot groups, world PvP, faction wars)" 0)
if(NOT BUILD_WORLD_AT_WAR)
  return()
endif()

if(NOT TARGET playerbot-v2)
  message(FATAL_ERROR "World at War needs the bots: configure with -DBUILD_PLAYERBOT_V2=1")
endif()

add_library(world-at-war STATIC)
CollectAndAddSourceFiles(world-at-war ${CMAKE_CURRENT_SOURCE_DIR}
  EXCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/conf
  HEADER_VISIBILITY PRIVATE)
target_include_directories(world-at-war PRIVATE ${CMAKE_SOURCE_DIR}/src/modules/PlayerbotV2)
target_link_libraries(world-at-war
  PRIVATE
    trinity-core-interface
    playerbot-v2
  PUBLIC
    game-interface)
if(WIN32)
  target_link_libraries(world-at-war PRIVATE crypt32)
endif()
set_target_properties(world-at-war PROPERTIES FOLDER "server")

trinity_add_module(world-at-war AddSC_world_at_war
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/world_at_war.conf.dist)
