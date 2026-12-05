# FISH LACK 3D - Visual Studio Edition

**Created by ED Eyad**

**GitHub:** [itsedeyad](https://github.com/itsedeyad)

**Computer Graphics Course Project**

[![Download for Windows](https://img.shields.io/badge/Download-Windows%20v1.0.0-2f6d35?style=for-the-badge&logo=windows)](https://github.com/itsedeyad/Fish-Lack-3D-Visual-Studio/releases/latest/download/Fish-Lack-3D-Visual-Studio-v1.0.0-Windows.zip)

[View release notes](https://github.com/itsedeyad/Fish-Lack-3D-Visual-Studio/releases/tag/v1.0.0) · [All releases](https://github.com/itsedeyad/Fish-Lack-3D-Visual-Studio/releases)

![Fish Lack 3D main menu](docs/images/menu.png)

## About the Game

Fish Lack 3D is an interactive lake fishing game built with **C++, OpenGL and FreeGLUT**. Aim your fishing rod, charge your cast, watch the float for a bite, and reel in fish while managing line tension.

Explore three fishing locations, manage your equipment and bait, and choose whether to keep or release each catch. Kept fish contribute to your income at the end of the day, helping you expand your fishing kit.

The project demonstrates 3D modeling, hierarchical transformations, lighting, animation, camera controls and real-time interaction through a playable environment.

## Features

- Three fishing locations: Forest Lake, Highland Lake and Willow Marsh.
- Six fish species with different movement, resistance and sale values.
- Casting power, bite timing and a line-tension challenge.
- Equipment shop, inventory, consumable bait and daily fishing orders.
- Classic Challenge, Full Day and Hardcore 60s fishing modes.
- Four camera views and a visible day-to-sunset transition.
- Sound effects and saved progression.

## How to Run

Download the **Visual Studio Windows release** using the button above, extract the complete ZIP, and run **LakeFishing3D.exe**. No compiler is needed to play.

The repository also includes a ready-to-run Release build in its root. Keep **freeglut.dll**, the included **MSVC runtime DLLs**, and the **assets** folder beside the executable. Supports Windows 10/11 x64 with OpenGL support.

This edition uses **MSVC and a FreeGLUT DLL**. It does not need libwinpthread-1.dll. The [original MinGW edition](https://github.com/itsedeyad/Fish-Lack-3D) remains in its separate repository.

See [Arabic Visual Studio instructions](VISUAL-STUDIO-AR.md) for setup, building, and the project layout.

## Screenshots

### Fishing at the Lake

![Fishing gameplay](docs/images/gameplay.png)

### Equipment Shop

![Fishing equipment shop](docs/images/shop.png)

## Build from Source

Install **Visual Studio Community 2022** with **Desktop development with C++**, **C++ CMake tools for Windows**, and a Windows SDK. The included **.vsconfig** lists the required components.

1. Clone or download this repository and extract it to a writable folder.
2. Run **Open Visual Studio.cmd**. It generates **FishLack3D.sln** for the current location and opens Visual Studio.
3. Select **Release | x64**, then build **LakeFishing3D**.
4. Press **F5**, or run **x64/Release/LakeFishing3D.exe**.

Alternatively, from PowerShell:

    powershell -NoProfile -ExecutionPolicy Bypass -File .\build.ps1 -Config Release
    powershell -NoProfile -ExecutionPolicy Bypass -File .\build.ps1 -Config Debug
    powershell -NoProfile -ExecutionPolicy Bypass -File .\build.ps1 -Config Release -Run

This project uses **C++17, MSVC x64, OpenGL, and the bundled modified FreeGLUT**. Debug and Release builds are supported.

Build outputs are **x64/Debug** and **x64/Release**. Debug uses **freeglutd.dll**; Release uses **freeglut.dll**. The ready-to-run executable in the repository root is a packaged copy; rebuilding updates the executable under **x64**, not the root copy.

Solution and project files are generated from **CMakeLists.txt** and are intentionally excluded from Git because they contain machine-specific paths. Re-run **Open Visual Studio.cmd** after moving the source folder. Application source remains split across **src**, and resources are in **assets**.

## Verification

Both **Debug | x64** and **Release | x64** builds were verified with Visual Studio 2022. An external validation harness passed **170 gameplay/input/render checks with 0 failures**, plus save round-trip and removed-F12 checks. A clean checkout rebuilt successfully, and the extracted Windows package passed startup, save creation, and normal window-close checks. Development bots, automated capture, benchmark code, and F12 capture are excluded from the application.

## Saved Progress

Your progress is stored in **`progress.save`** beside the executable. To start fresh, close the game and delete this file. The next launch will create a new profile.

Personal save files are excluded from this repository. Downloading the project gives each player a fresh profile.
