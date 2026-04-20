cmake_minimum_required(VERSION 3.20)
project(sdl3_demos C CXX Fortran)

set(CMAKE_C_STANDARD 23)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# ── Find SDL3 ─────────────────────────────────────────────────────────────────
find_package(SDL3 QUIET)
if(NOT SDL3_FOUND)
  find_package(PkgConfig REQUIRED)
  pkg_check_modules(SDL3 REQUIRED sdl3)
  add_library(SDL3::SDL3 INTERFACE IMPORTED)
  target_include_directories(SDL3::SDL3 INTERFACE ${SDL3_INCLUDE_DIRS})
  target_link_libraries(SDL3::SDL3 INTERFACE ${SDL3_LIBRARIES})
  target_link_directories(SDL3::SDL3 INTERFACE ${SDL3_LIBRARY_DIRS})
endif()

# ── C++ target ───────────────────────────────────────────────────────────────
add_executable(showwindow_cpp showwindow.cpp)
target_link_libraries(showwindow_cpp PRIVATE SDL3::SDL3)

# ── Fortran target ────────────────────────────────────────────────────────────
add_executable(showwindow_fortran sdl3.f90 showwindow.f90)
target_link_libraries(showwindow_fortran PRIVATE SDL3::SDL3)
target_compile_options(showwindow_fortran PRIVATE -std=f2018)

# Extract SDL3 include dirs and link flags for use in custom commands
get_target_property(_sdl3_incdirs SDL3::SDL3 INTERFACE_INCLUDE_DIRECTORIES)
set(_sdl3_iflags "")
if(_sdl3_incdirs)
  foreach(_d ${_sdl3_incdirs})
    list(APPEND _sdl3_iflags "-I${_d}")
  endforeach()
endif()

get_target_property(_sdl3_loc SDL3::SDL3 IMPORTED_LOCATION)
if(NOT _sdl3_loc)
  get_target_property(_sdl3_loc SDL3::SDL3 IMPORTED_LOCATION_RELWITHDEBINFO)
endif()
if(_sdl3_loc)
  get_filename_component(_sdl3_libdir "${_sdl3_loc}" DIRECTORY)
  set(_sdl3_lflags "-L${_sdl3_libdir}" "-lSDL3")
else()
  set(_sdl3_lflags "-lSDL3")
endif()

# ── Modula-2 target (gm2) ─────────────────────────────────────────────────────
find_program(GM2_EXECUTABLE gm2)
if(GM2_EXECUTABLE)
  set(M2_OUT ${CMAKE_CURRENT_BINARY_DIR}/showwindow_m2)
  set(M2_OBJ ${CMAKE_CURRENT_BINARY_DIR}/sdl3app_m2.o)

  add_custom_command(
    OUTPUT ${M2_OUT}
    COMMAND ${CMAKE_C_COMPILER}
            -std=c23
            -c ${CMAKE_CURRENT_SOURCE_DIR}/sdl3app.c
            ${_sdl3_iflags}
            -o ${M2_OBJ}
    COMMAND ${GM2_EXECUTABLE}
            -fiso
            -I${CMAKE_CURRENT_SOURCE_DIR}
            ${CMAKE_CURRENT_SOURCE_DIR}/ShowWindow.mod
            ${M2_OBJ}
            ${_sdl3_lflags}
            -o ${M2_OUT}
    DEPENDS
      ${CMAKE_CURRENT_SOURCE_DIR}/ShowWindow.mod
      ${CMAKE_CURRENT_SOURCE_DIR}/SDL3.def
      ${CMAKE_CURRENT_SOURCE_DIR}/SDLApp.def
      ${CMAKE_CURRENT_SOURCE_DIR}/sdl3app.c
    COMMENT "Building Modula-2 SDL3 demo"
    VERBATIM
  )
  add_custom_target(showwindow_modula2 ALL DEPENDS ${M2_OUT})
else()
  message(STATUS "gm2 not found — skipping Modula-2 target")
endif()

# ── Ada target (GNAT) ─────────────────────────────────────────────────────────
find_program(GNATMAKE_EXECUTABLE gnatmake)
if(GNATMAKE_EXECUTABLE)
  set(ADA_OUT ${CMAKE_CURRENT_BINARY_DIR}/showwindow_ada_bin)
  add_custom_command(
    OUTPUT ${ADA_OUT}
    COMMAND ${GNATMAKE_EXECUTABLE}
            -gnat2022
            -aI${CMAKE_CURRENT_SOURCE_DIR}
            -aO${CMAKE_CURRENT_BINARY_DIR}
            -D ${CMAKE_CURRENT_BINARY_DIR}
            ${CMAKE_CURRENT_SOURCE_DIR}/showwindow.adb
            -o ${ADA_OUT}
            -largs ${_sdl3_lflags}
    DEPENDS
      ${CMAKE_CURRENT_SOURCE_DIR}/showwindow.adb
      ${CMAKE_CURRENT_SOURCE_DIR}/sdl3.ads
    COMMENT "Building Ada SDL3 demo"
    VERBATIM
  )
  add_custom_target(showwindow_ada ALL DEPENDS ${ADA_OUT})
else()
  message(STATUS "gnatmake not found — skipping Ada target")
endif()

# ── COBOL target (GnuCOBOL) ───────────────────────────────────────────────────
find_program(GCOBOL_EXECUTABLE gcobol)
if(GCOBOL_EXECUTABLE)
  set(COBOL_OUT ${CMAKE_CURRENT_BINARY_DIR}/showwindow_cobol)
  set(COBOL_OBJ ${CMAKE_CURRENT_BINARY_DIR}/sdl3app_cobol.o)

  add_custom_command(
    OUTPUT ${COBOL_OUT}
    COMMAND ${CMAKE_C_COMPILER}
            -std=c23
            -c ${CMAKE_CURRENT_SOURCE_DIR}/sdl3app_cobol.c
            ${_sdl3_iflags}
            -o ${COBOL_OBJ}
    COMMAND ${GCOBOL_EXECUTABLE}
            -main
            -ffree-form
            ${CMAKE_CURRENT_SOURCE_DIR}/showwindow.cob
            ${COBOL_OBJ}
            ${_sdl3_lflags}
            -o ${COBOL_OUT}
    DEPENDS
      ${CMAKE_CURRENT_SOURCE_DIR}/showwindow.cob
      ${CMAKE_CURRENT_SOURCE_DIR}/sdl3app_cobol.c
    COMMENT "Building COBOL SDL3 demo"
    VERBATIM
  )
  add_custom_target(showwindow_cobol ALL DEPENDS ${COBOL_OUT})
else()
  message(STATUS "gcobol not found — skipping COBOL target")
endif()

# ── ALGOL 68 target (a68g) ────────────────────────────────────────────────────
find_program(A68G_EXECUTABLE a68g)
if(A68G_EXECUTABLE)
  set(A68G_HELPER ${CMAKE_CURRENT_BINARY_DIR}/sdl3app_algol68)
  set(A68G_OUT ${CMAKE_CURRENT_BINARY_DIR}/showwindow_algol68)

  add_custom_command(
    OUTPUT ${A68G_OUT}
    COMMAND ${CMAKE_C_COMPILER}
            -std=c23
            ${CMAKE_CURRENT_SOURCE_DIR}/sdl3app_algol68.c
            ${_sdl3_iflags}
            ${_sdl3_lflags}
            -o ${A68G_HELPER}
    COMMAND bash -c "printf '#!/bin/sh\\nexec ${A68G_EXECUTABLE} --script ${CMAKE_CURRENT_SOURCE_DIR}/showwindow.a68 ${A68G_HELPER}\\n' > ${A68G_OUT} && chmod +x ${A68G_OUT}"
    DEPENDS
      ${CMAKE_CURRENT_SOURCE_DIR}/showwindow.a68
      ${CMAKE_CURRENT_SOURCE_DIR}/sdl3app_algol68.c
    COMMENT "Building ALGOL 68 SDL3 demo"
    VERBATIM
  )
  add_custom_target(showwindow_algol68 ALL DEPENDS ${A68G_OUT})
else()
  message(STATUS "a68g not found — skipping ALGOL 68 target")
endif()
