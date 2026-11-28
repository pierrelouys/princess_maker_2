# Generic target: SDL2. Windows 10 (MinGW-w64) first; the sources are plain C99 + SDL2, so Linux, macOS and
# Android build from the same list (see docs/targets.md). The native PSP build uses psp/Makefile instead.
cmake_minimum_required(VERSION 3.10)
project(pm2 C)

set(CMAKE_C_STANDARD 99)
set(CMAKE_C_EXTENSIONS ON)          # gnu99: getcwd, strdup and friends on MinGW
if(NOT CMAKE_BUILD_TYPE)
  set(CMAKE_BUILD_TYPE Release)
endif()

set(PM2_CORE
  src/bb.c src/settings.c src/perf.c src/calendar.c src/font_fallback.c src/fs.c src/gaiji.c src/game.c src/gfx.c src/gfx_cpu.c src/loadscr.c
  src/dsksel.c src/savedata.c src/ending.c src/girlwin.c src/helpers.c src/iconwin.c src/items.c src/itemwin.c src/ivent.c src/main.c src/mainscr.c src/mmd.c src/music.c src/musya.c src/namein.c src/pointer.c src/pcalc.c src/pmd.c src/prims.c src/profwin.c src/pt1.c src/sas.c src/schedule.c src/symtab.c src/tour.c src/txfeed.c src/util.c src/anime.c src/vvram.c src/wingrp.c src/buildinfo.c)
set(PM2_SDL_BACKEND sdl/platform_sdl.c sdl/log_sdl.c)

find_package(SDL2 REQUIRED)

if(ANDROID)
  # SDL's Android project loads a shared library called "main". Untested sketch: see docs/targets.md.
  add_library(pm2 SHARED ${PM2_CORE} ${PM2_SDL_BACKEND})
  set_target_properties(pm2 PROPERTIES OUTPUT_NAME main)
else()
  add_executable(pm2 ${PM2_CORE} ${PM2_SDL_BACKEND})
endif()

target_include_directories(pm2 PRIVATE src ${CMAKE_BINARY_DIR})

# Build stamp for the log (UTC): buildinfo_gen.h is rewritten on every build, and buildinfo.c depends on it.
file(WRITE ${CMAKE_BINARY_DIR}/buildinfo_gen.h "#define PM2_BUILD_STAMP \"(not built yet)\"\n")
add_custom_target(pm2_buildinfo
  COMMAND ${CMAKE_COMMAND} -DOUT=${CMAKE_BINARY_DIR}/buildinfo_gen.h -P ${CMAKE_SOURCE_DIR}/cmake/buildinfo.cmake
  BYPRODUCTS ${CMAKE_BINARY_DIR}/buildinfo_gen.h)
add_dependencies(pm2 pm2_buildinfo)
set_source_files_properties(src/buildinfo.c PROPERTIES COMPILE_DEFINITIONS PM2_BUILD_HEADER=1
                            OBJECT_DEPENDS ${CMAKE_BINARY_DIR}/buildinfo_gen.h)
target_compile_definitions(pm2 PRIVATE PM2_SDL=1)
target_compile_options(pm2 PRIVATE -Wall -Wextra)

if(TARGET SDL2::SDL2main AND NOT ANDROID)
  target_link_libraries(pm2 PRIVATE SDL2::SDL2main)
endif()
if(TARGET SDL2::SDL2)
  target_link_libraries(pm2 PRIVATE SDL2::SDL2)
else()
  target_include_directories(pm2 PRIVATE ${SDL2_INCLUDE_DIRS})
  target_link_libraries(pm2 PRIVATE ${SDL2_LIBRARIES})
endif()
if(NOT WIN32)
  target_link_libraries(pm2 PRIVATE m)
endif()
if(MINGW)
  target_link_options(pm2 PRIVATE -static-libgcc)
endif()
