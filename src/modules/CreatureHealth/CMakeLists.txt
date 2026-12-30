# This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.

# Creature Health: separate health rates for the open world, dungeons and raids.
# Off by default: build with -DBUILD_CREATURE_HEALTH=1, then set CreatureHealth.Enable = 1.

option(BUILD_CREATURE_HEALTH "Build the Creature Health module (separate health rates for the open world, dungeons and raids)" 0)
if(NOT BUILD_CREATURE_HEALTH)
  return()
endif()

add_library(creature-health STATIC)
CollectAndAddSourceFiles(creature-health ${CMAKE_CURRENT_SOURCE_DIR}
  EXCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/conf
  HEADER_VISIBILITY PRIVATE)
target_link_libraries(creature-health
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)
set_target_properties(creature-health PROPERTIES FOLDER "server")

# Dungeon Ascension sets the health in dungeons: with it built, the dungeon values multiply its own
if(BUILD_DUNGEON_ASCENSION)
  target_link_libraries(creature-health PRIVATE dungeon-ascension)
  target_compile_definitions(creature-health PRIVATE CREATURE_HEALTH_WITH_ASCENSION)
endif()

trinity_add_module(creature-health AddSC_creature_health
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/creature_health.conf.dist)
