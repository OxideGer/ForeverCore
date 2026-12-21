# This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.

# Progress Together: the group follows its leader. Quests the leader takes are shared, objective progress is pooled,
# and nobody out-levels the leader. Off by default: build with -DBUILD_PROGRESS_TOGETHER=1, then set
# ProgressTogether.Enable = 1.

option(BUILD_PROGRESS_TOGETHER "Build the Progress Together module (shared group quest progress and leader level cap)" 0)
if(NOT BUILD_PROGRESS_TOGETHER)
  return()
endif()

add_library(progress-together STATIC)
CollectAndAddSourceFiles(progress-together ${CMAKE_CURRENT_SOURCE_DIR}
  EXCLUDE
    ${CMAKE_CURRENT_SOURCE_DIR}/conf
  HEADER_VISIBILITY PRIVATE)
target_link_libraries(progress-together
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)
set_target_properties(progress-together PROPERTIES FOLDER "server")

trinity_add_module(progress-together AddSC_progress_together
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/progress_together.conf.dist)
