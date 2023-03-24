---
title: Create a Hello World sample application
description: An introduction to NeL programming
published: true
date: 2023-03-24T10:03:44.873Z
tags: 
editor: markdown
dateCreated: 2022-03-07T02:32:57.317Z
---

<!-- The overall goal of this tutorial is as follows. We'll add an initial stub main.cpp to the personal project folder that just includes NLMISC::CApplicationContext, and then configure the CMake with the project folder, tools, and samples enabled. Disable MFC, Qt, Ryzom, NeLNS, and Snowballs. Then explain step by step how to set up the NL3D driver to open up a blank window, and have a basic game loop stub, with some basic initialization and release mechanism. At the end show the complete source code of what should've been created by following the tutorial. -->

A very minimal client example can be created that will print the text *"Hello, World!"* in the upper left of the screen.

We will guide you through setting up a personal NeL project, creating an initial main.cpp file, configuring CMake, and initializing the NeL driver to open up a blank window with a basic game loop. After that, you will learn how to create a simple text renderer, render the text, and position it on the screen.

This tutorial assumes you've already succeeded in [building the NeL source code](./).

# Project Setup

## Create your personal CMake project

Create a new **CMakeLists.txt** file in the **personal** folder of the code repository. This file contains the settings used to generate the application executable.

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

Inside the same folder, create a new file named `main.cpp`. This file will serve as the entry point for your project.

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
	// Release resources here
	// ...
}

// Main loop
void CMyGame::run()
{
	// Implement the main loop here
	// ...
}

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

From the build folder, using your command line terminal, reconfigure CMake with the additional `-DWITH_PERSONAL=ON` build setting. This will regenerate the build projects.

```
cmake -DWITH_PERSONAL=ON ..
```

Or use the CMake GUI to add the option.

<!-- TODO: Add very cropped screenshot here -->

### Windows

Open the **RyzomCore.sln** file in the **build** folder. Right click on the "**My Game**" project, click on **Set as Startup Project**. Then right click again, and open the **Properties** panel. Under the **Debugging** header, open the **\<Edit\>** window for the **Environment** option, and fill in the directories containing the binaries from the externals package. Then push **OK** and save the project. This way the executable will find all the libraries without having to copy them manually.

```bat
PATH=C:\2022q2_external_v143_x64\zlib\bin;C:\2022q2_external_v143_x64\curl\bin;C:\2022q2_external_v143_x64\openssl\bin;C:\2022q2_external_v143_x64\libjpeg\bin;C:\2022q2_external_v143_x64\libpng\bin;C:\2022q2_external_v143_x64\libxml2\bin;C:\2022q2_external_v143_x64\freetype\bin;C:\2022q2_external_v143_x64\ogg\bin;C:\2022q2_external_v143_x64\vorbis\bin;C:\2022q2_external_v143_x64\openal-soft\bin;C:\2022q2_external_v143_x64\lua\bin;C:\2022q2_external_v143_x64\luabind\bin;C:\2022q2_external_v143_x64\mariadb-connector-c\bin;C:\2022q2_external_v143_x64\assimp\bin;C:\2022q2_external_v143_x64\ffmpeg\bin;C:\2022q2_external_v143_x64\gles\bin;C:\2022q2_external_v143_x64\msquic\bin;C:\2022q2_external_v143_x64\protobuf\bin;C:\2022q2_external_v143_x64\squish\bin;C:\2022q2_external_v143_x64\qt5\bin;C:\2022q2_external_v143_x64\qt5\plugins;%PATH%
QT_PLUGIN_PATH=C:\2022q2_external_v143_x64\qt5\plugins
```

Switch to the **Debug** build target, and hit the **Build Solution** button to build your project.

### Linux

Just run Ninja to build your project.

```bash
ninja
```

<!-- Previous tutorial goes here -->

# Basic game loop

## Set up the graphics driver

Open the `main.cpp` file in your project folder and include the necessary headers:

```cpp
#include <nel/3d/u_driver.h>
```

Add a member variable for the NL3D driver to the game class.

```cpp
// Main game class
class CMyGame
{
public:
	CMyGame();
	~CMyGame();
	void run();

private:
  // Graphics driver
  NL3D::UDriver *m_Driver;
};
```

In the constructor method, initialize the graphics driver and open a blank window.

To initialize the graphics driver, use the `createDriver()` method of the `NL3D::UDriver` class. If the driver cannot be created, display an error message using the `nlerror()` method.

Then initialize the window using the `setDisplay()` method of the driver. You can pass in a `NL3D::UDriver::CMode` object to specify the dimensions and color depth of the window. You can also set the window title using the `setWindowTitle()` method of the driver.

```cpp
CMyGame::CMyGame()
{
	// Create the graphics driver
	m_Driver = NL3D::UDriver::createDriver();
	if (!m_Driver)
	{
		nlerror("Failed to create driver");
		return;
	}

	// Initialize the window
	m_Driver->setDisplay(NL3D::UDriver::CMode(800, 600, 32));

	// Set the window title
	m_Driver->setWindowTitle(ucstring("My Game"));
}
```

In the destructor, release any resources used.

```cpp
CMyGame::~CMyGame()
{
	// Release resources and delete the driver
	m_Driver->release();
	delete m_Driver;
}
```

Implement a basic game loop in the `run()` method.

This loop should repeat until the window is closed or the application is exited. You must check the `isActive()` method of the graphics driver to verify if the window still exists. In order for the window to receive event messages, such as user input, from the window manager, the events will be received using the `pump()` method on the `EventServer` of the driver.

Use the `clearBuffers()` method of the driver to clear the screen with a specified color, and `swapBuffers()` to display the updated screen.

```cpp
void CMyGame::run()
{
	// Main game loop
	while (m_Driver->isActive())
	{
		// Update window messages
		m_Driver->EventServer.pump();

		// Clear the screen
		m_Driver->clearBuffers(NLMISC::CRGBA(0, 0, 128));
		m_Driver->swapBuffers();
	}
}
```

Now, compile and run your project. When running your project, you should see a blank window with the title "My Game". However, it will stay open when you try to close it.

### Handle window events

To make the window close, you must register a listener for the relevant window event. Include the event listener header, and modify the game class to inherit from `IEventListener`. You'll also need a variable in your class to flag when the window is being closed. The `release()` call on the driver will actually close the window.

```cpp
#include <nel/misc/event_listener.h>
```

```cpp
class CMyGame : public IEventListener
{
public:
	CMyGame();
	~CMyGame();
	void run();

	virtual void operator()(const CEvent &event) NL_OVERRIDE;

private:
	// Graphics driver
	NL3D::UDriver *m_Driver;
	bool m_CloseWindow;
};
```

Implement the event handler for the window close message, and update the main loop to exit when the close event has been flagged.

```cpp
// Handle events
void CMyGame::operator()(const CEvent &event)
{
	// Handle events
	if (event == EventCloseWindowId)
	{
		m_CloseWindow = true;
	}
}
```

```cpp
void CMyGame::run()
{
	// Main game loop
	while (m_Driver->isActive() && !m_CloseWindow)
	{
		// ...
	}
}
```

Initialize the flag, and register the listener to handle the window close event.

```cpp
CMyGame::CMyGame()
    : m_CloseWindow(false)
{
	// ...
 
	// Add event listeners
	m_Driver->EventServer.addListener(EventCloseWindowId, this);
 
	// ...
}
```

The window should now remain open until you close it manually.

# Conclusion

At this point, you should have set up a personal NeL project, configured CMake, initialized the NeL 3D driver, opened a blank window, and implemented a basic game loop. You can now build upon this foundation to create more advanced functionality, such as rendering text and 3D shapes, in subsequent parts of the tutorial.

Here's the complete source of the tutorial project at this point.

```cpp
#include <nel/misc/types_nl.h>
#include <nel/misc/app_context.h>
#include <nel/misc/event_listener.h>
#include <nel/misc/debug.h>
#include <nel/3d/u_driver.h>

using namespace std;
using namespace NLMISC;

// Main game class
class CMyGame : public IEventListener
{
public:
	CMyGame();
	~CMyGame();
	void run();

	virtual void operator()(const CEvent &event) NL_OVERRIDE;

private:
	// Graphics driver
	NL3D::UDriver *m_Driver;
	bool m_CloseWindow;
};

// Initialize game resources
CMyGame::CMyGame()
    : m_CloseWindow(false)
{
	// Create the graphics driver
	m_Driver = NL3D::UDriver::createDriver();
	if (!m_Driver)
	{
		nlerror("Failed to create driver");
		return;
	}

	// Add event listeners
	m_Driver->EventServer.addListener(EventCloseWindowId, this);

	// Initialize the window
	m_Driver->setDisplay(NL3D::UDriver::CMode(800, 600, 32));

	// Set the window title
	m_Driver->setWindowTitle(ucstring("My Game"));
}

// Release game resources
CMyGame::~CMyGame()
{
	// Release resources and delete the driver
	m_Driver->release();
	delete m_Driver;
}

// Main loop
void CMyGame::run()
{
	// Main game loop
	while (m_Driver->isActive() && !m_CloseWindow)
	{
		// Update window messages
		m_Driver->EventServer.pump();

		// Clear the screen
		m_Driver->clearBuffers(NLMISC::CRGBA(0, 0, 128));
		m_Driver->swapBuffers();
	}
}

// Handle events
void CMyGame::operator()(const CEvent &event)
{
	// Handle events
	if (event == EventCloseWindowId)
	{
		m_CloseWindow = true;
	}
}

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


<!-- 
# Build and run the project

Open the build project using Visual Studio on Windows and build the solution, or simply run `ninja` on Linux.

Add the **data/n019003l.pfb** font file [from the Snowballs data](https://cdn.ryzom.dev/pub/assets/snowballs-data-20030801.zip) into a new **data** folder in the same folder that holds the **nel_hello_world** executable.

Run the **my_game** executable. It will open a new window with *"Hello, World!"* printed in the upper left of the screen. You can close it using **SHIFT+ESC**.
 -->
<!-- TODO: Add screenshot here -->



# What's next

* [Fork NeL on GitHub](https://github.com/ryzom/ryzomcore/issues), create your own working branch, and write your own game, or [play the Snowballs demo game](./snowballs)!
* Find more tutorials and reference guides under each NeL library section in the [NeL documentation](./).