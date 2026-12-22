# This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.

# Living Factions: world bots roam in groups, fight the other faction and wage raid wars. Off by default: build with
# -DBUILD_LIVING_FACTIONS=1, then set LivingFactions.Enable = 1.

option(BUILD_LIVING_FACTIONS "Build the Living Factions module (bot groups, world PvP, faction wars)" 0)
if(NOT BUILD_LIVING_FACTIONS)
  return()
endif()

# PlayerbotV2 comes later in the alphabet: its switch is known here, its target not yet.
if(NOT BUILD_PLAYERBOT_V2)
  message(FATAL_ERROR "Living Factions needs the bots: configure with -DBUILD_PLAYERBOT_V2=1")
endif()

add_library(living-factions STATIC)
CollectAndAddSourceFiles(living-factions ${CMAKE_CURRENT_SOURCE_DIR}
  EXCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/conf
  HEADER_VISIBILITY PRIVATE)
target_include_directories(living-factions PRIVATE ${CMAKE_SOURCE_DIR}/src/modules/PlayerbotV2)
target_link_libraries(living-factions
  PRIVATE
    trinity-core-interface
    playerbot-v2
  PUBLIC
    game-interface)
if(WIN32)
  target_link_libraries(living-factions PRIVATE crypt32)
endif()
set_target_properties(living-factions PROPERTIES FOLDER "server")

trinity_add_module(living-factions AddSC_living_factions
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/living_factions.conf.dist)
