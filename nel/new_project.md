---
title: Set up a new personal NeL project
description: 
published: true
date: 2023-05-22T21:38:05.624Z
tags: 
editor: markdown
dateCreated: 2023-03-24T10:12:17.136Z
---

<!-- The overall goal of this tutorial is as follows. We'll add an initial stub main.cpp to the personal project folder that just includes NLMISC::CApplicationContext, and then configure the CMake with the project folder, tools, and samples enabled. Disable MFC, Qt, Ryzom, NeLNS, and Snowballs. Then explain step by step how to set up the NL3D driver to open up a blank window, and have a basic game loop stub, with some basic initialization and release mechanism. At the end show the complete source code of what should've been created by following the tutorial. -->

A very minimal game application can be created that will print the text "**Hello, World!**" in the upper left of the screen.

In this series of tutorials, we will guide you through setting up a personal **NeL** project, creating an initial main.cpp file, configuring CMake, and initializing the NeL driver to open up a blank window with a basic game loop. After that, you will learn how to create a simple text renderer, render the text, and position it on the screen.

This tutorial assumes you've already succeeded in building the NeL source code [using Visual Studio on Windows](./compile_windows) or [using GCC on Linux](./compile_linux).

# Project Setup

## Create your personal CMake project

Create a new `CMakeLists.txt` text file in the `ryzomcore/personal` folder. This file will contain the settings used to generate the application executable.

```cmake
FILE(GLOB SRCS *.cpp)
FILE(GLOB HDRS *.h)
FILE(GLOB RECS *.rc)

SOURCE_GROUP("" FILES ${SRCS} ${HDRS} ${RECS})
ADD_EXECUTABLE(my_game ${SRCS} ${HDRS} ${RECS})

TARGET_LINK_LIBRARIES(my_game nelmisc nel3d nelsound)
NL_DEFAULT_PROPS(my_game "My Game")
NL_ADD_RUNTIME_FLAGS(my_game)

INSTALL(TARGETS my_game RUNTIME DESTINATION ${NL_BIN_PREFIX} COMPONENT personal)
```

## Add a main source code file

Create a new `main.cpp` text file inside the same `ryzomcore/personal` folder. This file will serve as the code entry point for your "**My Game**" project.

```cpp
#include <nel/misc/types_nl.h>
#include <nel/misc/app_context.h>
#include <nel/misc/debug.h>

using namespace std;
using namespace NLMISC;

// Main game class
class CMyGame
{
public:
	CMyGame();
	~CMyGame();
	void run();

private:
	// Graphics driver
  // ...
};

// Initialize game resources
CMyGame::CMyGame()
{
	// Initialize the NeL driver, and other required components here
	// ...
}

// Release game resources
CMyGame::~CMyGame()
{
	// Release the driver's resources
	// ...
}

// Main loop
void CMyGame::run()
{
	// Main game loop
	// ...
}

// Handle events
// ...

// Main function
int main(int argc, char *argv[])
{
	// Create the application context
	CApplicationContext applicationContext;

	// Run the game
	CMyGame myGame;
	myGame.run();

	return EXIT_SUCCESS;
}
```

This source files sets up the application singleton context for NeL, and prepares an empty game class to get started.

## Reconfigure and build

Reconfigure CMake with the `-DWITH_PERSONAL=ON` build setting, using your command line terminal from the `ryzomcore/build` folder. This will add a new "**My Game**" project (referenced from *ryzomcore/personal*) to `ryzomcore/build`, and regenerate the whole `ryzomcore/build/RyzomCore.sln` solution.

```
cmake -DWITH_PERSONAL=ON ..
```

Or use the CMake GUI to add the option.

<!-- TODO: Add very cropped screenshot here -->

### Configuring the libraries on Windows

Open the `ryzomcore/build/RyzomCore.sln` solution, and set "**My Game**" as the startup project (right click the project title to open the menu, and select **Set as Startup Project**).
Right click the "**My Game**" project again, select **Properties** to open the **My Game property window**.
In this property window, select the **Debugging** header, and locate the **Environment** line.
Open the **\<Edit...\>** window option by clicking in the blank value field, and fill the top text edit with the whole `PATH` text block from below (it's the path to the external packages's binaries):

```bat
PATH=C:\2022q2_external_v143_x64\zlib\bin;C:\2022q2_external_v143_x64\curl\bin;C:\2022q2_external_v143_x64\openssl\bin;C:\2022q2_external_v143_x64\libjpeg\bin;C:\2022q2_external_v143_x64\libpng\bin;C:\2022q2_external_v143_x64\libxml2\bin;C:\2022q2_external_v143_x64\freetype\bin;C:\2022q2_external_v143_x64\ogg\bin;C:\2022q2_external_v143_x64\vorbis\bin;C:\2022q2_external_v143_x64\openal-soft\bin;C:\2022q2_external_v143_x64\lua\bin;C:\2022q2_external_v143_x64\luabind\bin;C:\2022q2_external_v143_x64\mariadb-connector-c\bin;C:\2022q2_external_v143_x64\assimp\bin;C:\2022q2_external_v143_x64\ffmpeg\bin;C:\2022q2_external_v143_x64\gles\bin;C:\2022q2_external_v143_x64\msquic\bin;C:\2022q2_external_v143_x64\protobuf\bin;C:\2022q2_external_v143_x64\squish\bin;C:\2022q2_external_v143_x64\qt5\bin;C:\2022q2_external_v143_x64\qt5\plugins;%PATH%
QT_PLUGIN_PATH=C:\2022q2_external_v143_x64\qt5\plugins
```

Press **OK** twice to close the modals, then save the "**My Game**" project.
The external libraries are now fully referenced.

Switch to the **Debug** build target, and hit the **Build Solution** button to build your "**My Game**" project.

### Configuring the libraries on Linux

Just run Ninja to build your new project.

```bash
ninja
```

# What's next

* In the next part of this tutorial series, you will learn how to write a [main game loop](./main_game_loop).