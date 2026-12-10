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
  src/bb.c src/settings.c src/perf.c src/calendar.c src/font_fallback.c src/fs.c src/gaiji.c src/game.c src/gfx.c src/gfx_cpu.c src/gm.c src/loadscr.c
  src/dsksel.c src/savedata.c src/ending.c src/girlwin.c src/helpers.c src/iconwin.c src/items.c src/itemwin.c src/ivent.c src/main.c src/mainscr.c src/mmd.c src/music.c src/musya.c src/namein.c src/pointer.c src/pcalc.c src/pmd.c src/prims.c src/profwin.c src/pt1.c src/schedule.c src/symtab.c src/tour.c src/txfeed.c src/util.c src/anime.c src/vvram.c src/wingrp.c src/buildinfo.c)
set(PM2_SDL_BACKEND src/platform_sdl.c src/log_sdl.c)
if(PM2_WEB)
  # Browser target (build.sh web): clang from wasi-sdk to WebAssembly, the page is web/ (index.html, pm2.js). No SDL, no Emscripten.
  set(PM2_SDL_BACKEND src/platform_web.c src/log_sdl.c)
endif()

if(NOT PM2_WEB)
  find_package(SDL2 REQUIRED)
endif()

if(ANDROID)
  # SDL's Android project loads a shared library called "main". Untested sketch: see docs/targets.md.
  add_library(pm2 SHARED ${PM2_CORE} ${PM2_SDL_BACKEND})
  set_target_properties(pm2 PROPERTIES OUTPUT_NAME main)
else()
  set(PM2_SOURCES ${PM2_CORE} ${PM2_SDL_BACKEND})
  if(WIN32)
    enable_language(RC)                 # exe icon: src/pm2.rc, the .ico is found through the assets/ include path below
    set_source_files_properties(src/pm2.rc PROPERTIES OBJECT_DEPENDS ${CMAKE_SOURCE_DIR}/assets/pm2port.ico)
    list(APPEND PM2_SOURCES src/pm2.rc)
  endif()
  add_executable(pm2 ${PM2_SOURCES})
endif()

target_include_directories(pm2 PRIVATE src ${CMAKE_BINARY_DIR} $<$<COMPILE_LANGUAGE:RC>:${CMAKE_SOURCE_DIR}/assets>)

# Build stamp for the log (UTC): buildinfo_gen.h is rewritten on every build, and buildinfo.c depends on it.
file(WRITE ${CMAKE_BINARY_DIR}/buildinfo_gen.h "#define PM2_BUILD_STAMP \"(not built yet)\"\n")
add_custom_target(pm2_buildinfo
  COMMAND ${CMAKE_COMMAND} -DOUT=${CMAKE_BINARY_DIR}/buildinfo_gen.h -P ${CMAKE_SOURCE_DIR}/cmake/buildinfo.cmake
  BYPRODUCTS ${CMAKE_BINARY_DIR}/buildinfo_gen.h)
add_dependencies(pm2 pm2_buildinfo)
set_source_files_properties(src/buildinfo.c PROPERTIES COMPILE_DEFINITIONS PM2_BUILD_HEADER=1
                            OBJECT_DEPENDS ${CMAKE_BINARY_DIR}/buildinfo_gen.h)
if(PM2_WEB)
  target_compile_definitions(pm2 PRIVATE PM2_WEB=1)
  set_target_properties(pm2 PROPERTIES SUFFIX ".wasm")
  # 1 MB C stack, memory grows on demand (the JS side re-reads memory.buffer after every call that can grow it)
  target_link_options(pm2 PRIVATE -Wl,-z,stack-size=1048576 -Wl,--initial-memory=67108864 -Wl,--max-memory=1073741824 -Wl,--strip-all)
else()
  target_compile_definitions(pm2 PRIVATE PM2_SDL=1)
endif()
option(PM2_FASTFWD "Hold Tab to fast-forward (debug aid, SDL and web)" OFF)
if(PM2_FASTFWD)
  target_compile_definitions(pm2 PRIVATE PM2_FASTFWD=1)
endif()
target_compile_options(pm2 PRIVATE -Wall -Wextra)

if(PM2_WEB)
elseif(TARGET SDL2::SDL2main AND NOT ANDROID)
  target_link_libraries(pm2 PRIVATE SDL2::SDL2main)
endif()
if(PM2_WEB)
elseif(TARGET SDL2::SDL2)
  target_link_libraries(pm2 PRIVATE SDL2::SDL2)
else()
  target_include_directories(pm2 PRIVATE ${SDL2_INCLUDE_DIRS})
  target_link_libraries(pm2 PRIVATE ${SDL2_LIBRARIES})
endif()
if(NOT WIN32 AND NOT PM2_WEB)
  target_link_libraries(pm2 PRIVATE m)
endif()
if(MINGW)
  target_link_options(pm2 PRIVATE -static-libgcc)
endif()
# Windows: link as a GUI program. Without this pm2.exe is a console program, and Windows opens an empty console window next to
# the game window (the game prints nothing there; the log goes to pm2_log.txt). -DPM2_CONSOLE=ON brings the console back (stderr).
option(PM2_CONSOLE "Windows: keep the console window (shows stderr)" OFF)
if(WIN32 AND NOT PM2_CONSOLE)
  if(MSVC)
    target_link_options(pm2 PRIVATE /SUBSYSTEM:WINDOWS /ENTRY:mainCRTStartup)
  else()
    target_link_options(pm2 PRIVATE -mwindows)
  endif()
endif()
