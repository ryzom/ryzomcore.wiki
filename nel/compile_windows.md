---
title: Compile NeL using Visual Studio on Windows
description: 
published: true
date: 2023-03-26T20:24:43.149Z
tags: 
editor: markdown
dateCreated: 2022-03-10T07:07:33.495Z
---

This guide covers the process of compiling the **NeL engine** using Visual Studio 2019 or later on **Windows**. The steps below will help you set up the environment, clone the repository, and build the project.

# Prerequisites

## Download 3rd Party Libraries

Download and extract the 3rd party external libraries package.

<!-- Synchronize with https://wiki.ryzom.dev/e/en/development/quickstart_windows -->

* **Source**: *(Optional)* https://cdn.ryzom.dev/core/2026q4_external_v143_x64_src.7z *(3.71 GiB)*
  * Extract to **C:\\2026q4_external_v143_x64_src**
* **Binaries and Debug Symbols**: https://cdn.ryzom.dev/core/2026q4_external_v143_x64.7z *(2.03 GiB)*
  * Extract to **C:\\2026q4_external_v143_x64**

## Install Required Software

Make sure to have the following tools and SDKs installed on your system.

<!-- Synchronize partially with https://wiki.ryzom.dev/e/en/development/quickstart_windows -->

* **Git**: https://www.sourcetreeapp.com/ or https://community.chocolatey.org/packages/git
* **Visual Studio 2022**: https://visualstudio.microsoft.com/vs/
  * Workloads: **Desktop development with C++**
    * Individual components:
      * **Windows 11 SDK (latest)**
      * **C++ MFC for latest v143 build tools (x86 & x64)**
      * **C++ ATL for latest v143 build tools (x86 & x64)**
* **Microsoft DirectX SDK (June 2010)**: https://www.microsoft.com/en-us/download/details.aspx?id=6812
* **CMake**: https://cmake.org/ or https://community.chocolatey.org/packages/cmake

## Get the Ryzom Core Repository

Open a command line terminal, and browse to a directory where you want to build your project. Clone the Ryzom Core repository from GitHub into a `ryzomcore` subdirectory.

```bash
git clone https://github.com/ryzom/ryzomcore.git
```

# Build Project

## Generate Build Project with CMake

Create a build directory under the ryzomcore repository folder and navigate to it.

```bash
cd ryzomcore
mkdir build
cd build
```

Run CMake with the tools, samples, and Assimp set to ON, and MFC, Qt, Ryzom, NeLNS, and Snowballs set to OFF. Replace the paths in the CMAKE_PREFIX_PATH option with the appropriate paths for your system.

```bash
cmake -G "Visual Studio 17 2022" -DWITH_NEL_TOOLS=ON -DWITH_NEL_SAMPLES=ON -DWITH_ASSIMP=ON -DWITH_NEL_TESTS=OFF -DWITH_MFC=OFF -DWITH_QT=OFF -DWITH_RYZOM=OFF -DWITH_NELNS=OFF -DWITH_SNOWBALLS=OFF -DWITH_EXTERNAL=OFF -DWITH_STATIC_LIBXML2=OFF -DWITH_STATIC_CURL=OFF -DWITH_LUA51=OFF -DWITH_LUA55=ON "-DCMAKE_PREFIX_PATH=C:\2026q4_external_v143_x64\zlib;C:\2026q4_external_v143_x64\openssl;C:\2026q4_external_v143_x64\curl;C:\2026q4_external_v143_x64\libjpeg;C:\2026q4_external_v143_x64\libpng;C:\2026q4_external_v143_x64\giflib;C:\2026q4_external_v143_x64\libxml2;C:\2026q4_external_v143_x64\libxslt;C:\2026q4_external_v143_x64\freetype;C:\2026q4_external_v143_x64\squish;C:\2026q4_external_v143_x64\ogg;C:\2026q4_external_v143_x64\vorbis;C:\2026q4_external_v143_x64\ffmpeg;C:\2026q4_external_v143_x64\openal-soft;C:\2026q4_external_v143_x64\lua;C:\2026q4_external_v143_x64\luabind;C:\2026q4_external_v143_x64\mariadb-connector-c;C:\2026q4_external_v143_x64\assimp;C:\2026q4_external_v143_x64\msquic;C:\2026q4_external_v143_x64\boost;C:\2026q4_external_v143_x64\qt5" ..
```

## Build the Project

Open the **RyzomCore.sln** file in the **build** folder. Switch to the **Debug** build target, and hit the **Build Solution** button to build your project. This might take a while!

# What's next

* [Set up a new personal project](./new_project) and [write a main game loop](./main_game_loop) to [create a Hello World sample application](./hello_world)