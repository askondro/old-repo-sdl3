# SDL3 Multi-Language Window Demos

A collection of minimal SDL3 "show a window" demos written in five different programming languages, all built with CMake. The goal is to demonstrate that SDL3 can be used from a variety of languages beyond C and C++.

## Languages

| Target | Language | Source |
|--------|----------|--------|
| `showwindow_cpp` | C++ | `showwindow.cpp` |
| `showwindow_fortran` | Fortran 2018 | `sdl3.f90`, `showwindow.f90` |
| `showwindow_modula2` | Modula-2 (gm2) | `ShowWindow.mod`, `SDL3.def`, `SDLApp.def`, `sdl3app.c` |
| `showwindow_ada` | Ada 2022 (GNAT) | `showwindow.adb`, `sdl3.ads` |
| `showwindow_cobol` | COBOL (gcobol) | `showwindow.cob`, `sdl3app_cobol.c` |

## Requirements

- CMake 3.20+
- SDL3 (detected via `find_package` or `pkg-config`)
- A C23-capable C compiler
- Language toolchains as needed: `g++` (C++), `gfortran` (Fortran), `gm2` (Modula-2), `gnatmake` (Ada), `gcobol` (COBOL)

Missing toolchains are skipped automatically — you only need the ones for the languages you want to build.

## Build

```sh
cmake -B build
cmake --build build
```

## About

This project was created by [Claude AI](https://claude.ai) (Anthropic).
