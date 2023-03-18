---
title: Tutorial NeL Part 1
description: 
published: true
date: 2023-03-18T05:49:42.012Z
tags: 
editor: markdown
dateCreated: 2023-03-18T01:59:31.723Z
---

<!-- The overall goal of this tutorial is as follows. We'll teach how to get the Ryzom Core repo, add an initial stub main.cpp to the personal project folder that just includes NLMISC::CApplicationContext, and then configure the CMake with the project folder, tools, and samples enabled. Disable MFC, Qt, Ryzom, NeLNS, and Snowballs. Then explain step by step how to set up the NL3D driver to open up a blank window, and have a basic game loop stub, with some basic initialization and release mechanism. At the end show the complete source code of what should've been created by following the tutorial. -->

In this tutorial, we will guide you through setting up a Ryzom Core project, creating an initial main.cpp file, configuring CMake, and initializing the NeL driver to open up a blank window with a basic game loop.

## Get the Ryzom Core Repository

First, clone the Ryzom Core repository from GitHub:

```bash
git clone https://github.com/ryzom/ryzomcore.git
```

## Create Your Personal Project

Inside the `personal` folder, create a new file named `main.cpp`. This file will serve as the entry point for your project.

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
	// Initialize the NeL driver, event listener, and other required components here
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

Add a `CMakeLists.txt` file with the following contents.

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

## Configure CMake

To configure CMake, create a `build` directory under the `ryzomcore` repository folder.

```bash
mkdir build
cd build
```

Run CMake with the project folder, tools, samples, and Assimp set to `ON`, and MFC, Qt, Ryzom, NeLNS, and Snowballs set to `OFF`.

### Windows

The `CMAKE_PREFIX_PATH` option should point to your externals package on Windows. With the following command, we'll generate a Visual Studio 2022 project.

```bash
cmake -G "Visual Studio 17 2022" -DWITH_PERSONAL=ON -DWITH_NEL_TOOLS=ON -DWITH_NEL_SAMPLES=ON -DWITH_ASSIMP=ON -DWITH_NEL_TESTS=OFF -DWITH_MFC=OFF -DWITH_QT=OFF -DWITH_RYZOM=OFF -DWITH_NELNS=OFF -DWITH_SNOWBALLS=OFF -DWITH_EXTERNAL=OFF -DWITH_STATIC_LIBXML2=OFF "-DCMAKE_PREFIX_PATH=C:\2022q2_external_v143_x64\zlib;C:\2022q2_external_v143_x64\openssl;C:\2022q2_external_v143_x64\curl;C:\2022q2_external_v143_x64\libjpeg;C:\2022q2_external_v143_x64\libpng;C:\2022q2_external_v143_x64\libxml2;C:\2022q2_external_v143_x64\freetype;C:\2022q2_external_v143_x64\squish;C:\2022q2_external_v143_x64\ogg;C:\2022q2_external_v143_x64\vorbis;C:\2022q2_external_v143_x64\ffmpeg;C:\2022q2_external_v143_x64\openal-soft;C:\2022q2_external_v143_x64\lua;C:\2022q2_external_v143_x64\luabind;C:\2022q2_external_v143_x64\ffmpeg;C:\2022q2_external_v143_x64\mariadb-connector-c;C:\2022q2_external_v143_x64\assimp;C:\2022q2_external_v143_x64\qt5;C:\2022q2_external_v143_x64\boost" ..
```

Open the **RyzomCore.sln** file in the **build** folder. Right click on the "**My Game**" project, click on **Set as Startup Project**. Then right click again, and open the **Properties** panel. Under the **Debugging** header, open the **\<Edit\>** window for the **Environment** option, and fill in the directories containing the binaries from the externals package. Then push **OK** and save the project. This way the executable will find all the libraries without having to copy them manually.

```bat
PATH=C:\2022q2_external_v143_x64\zlib\bin;C:\2022q2_external_v143_x64\curl\bin;C:\2022q2_external_v143_x64\openssl\bin;C:\2022q2_external_v143_x64\libjpeg\bin;C:\2022q2_external_v143_x64\libpng\bin;C:\2022q2_external_v143_x64\libxml2\bin;C:\2022q2_external_v143_x64\freetype\bin;C:\2022q2_external_v143_x64\ogg\bin;C:\2022q2_external_v143_x64\vorbis\bin;C:\2022q2_external_v143_x64\openal-soft\bin;C:\2022q2_external_v143_x64\lua\bin;C:\2022q2_external_v143_x64\luabind\bin;C:\2022q2_external_v143_x64\mariadb-connector-c\bin;C:\2022q2_external_v143_x64\assimp\bin;C:\2022q2_external_v143_x64\ffmpeg\bin;C:\2022q2_external_v143_x64\gles\bin;C:\2022q2_external_v143_x64\msquic\bin;C:\2022q2_external_v143_x64\protobuf\bin;C:\2022q2_external_v143_x64\squish\bin;C:\2022q2_external_v143_x64\qt5\bin;C:\2022q2_external_v143_x64\qt5\plugins;%PATH%
QT_PLUGIN_PATH=C:\2022q2_external_v143_x64\qt5\plugins
```

Switch to the **Debug** build target, and hit the **Build Solution** button to build your project. This might take a while!

### Linux

On Linux distributions, the externals are installed through the package manager, and the `CMAKE_PREFIX_PATH` should be omitted. Here we'll use Ninja to build the project.

```bash
cmake -G "Ninja" -DWITH_PERSONAL=ON -DWITH_NEL_TOOLS=ON -DWITH_NEL_SAMPLES=ON -DWITH_ASSIMP=ON -DWITH_NEL_TESTS=OFF -DWITH_MFC=OFF -DWITH_QT=OFF -DWITH_RYZOM=OFF -DWITH_NELNS=OFF -DWITH_SNOWBALLS=OFF -DWITH_EXTERNAL=OFF -DWITH_STATIC_LIBXML2=OFF ..
```

To build the project, simply run Ninja from the build folder using the following command line.

```bash
ninja
```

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

This loop should repeat until the window is closed or the application is exited. You can use the `isActive()` method of the graphics driver to check if the window is still open. In order for the window to receive event messages, such as user input, from the window manager, the events will be received using the `pump()` method on the `EventServer` of the driver.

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

Now, compile and run your project.

### Handle window events

When running your project, you should see a blank window with the title "My Game". However, it will stay open when you try to close it. To handle this, you must register a listener for the relevant window events. Include the event listener header, and modify the game class to inherit from `IEventListener`. Also add a flag to handle the window being closed, the final `release()` call on the driver will actually close the window.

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

By following this tutorial, you should have set up a Ryzom Core project, configured CMake, initialized the NeL 3D driver, opened a blank window, and implemented a basic game loop. You can now build upon this foundation to create more advanced functionality, such as rendering text and 3D shapes, in subsequent parts of the tutorial.

Here's the complete source of the tutorial project at this point.

```cpp
```


---
---
---
---


Person: 
- Keep going

ChatGPT: 
- 
## Step 6: Implement Basic Game State Switching

To implement basic game state switching, create an enumeration for different game states:

```cpp
enum class EGameState
{
  Init,
  Running,
  Exit
};
```



Modify the `CMyApplication` class to include a game state member variable:

```cpp
class CMyApplication : public NLMISC::CApplicationContext
{
public:
  void run();

private:
  EGameState m_GameState;
};
```



In the `run()` method, initialize the game state to `EGameState::Init` and modify the game loop to switch between game states:

```cpp
void CMyApplication::run()
{
  // Initialize the game state
  m_GameState = EGameState::Init;

  // ...

  // Main game loop
  while (driver->isActive())
  {
    switch (m_GameState)
    {
      case EGameState::Init:
        // Perform initialization tasks
        m_GameState = EGameState::Running;
        break;

      case EGameState::Running:
        // Update and render the scene
        driver->clearBuffers(NLMISC::CRGBA(0, 0, 0));
        driver->swapBuffers();
        break;

      case EGameState::Exit:
        // Perform cleanup tasks
        driver->release();
        delete driver;
        return;
    }
  }
}
```



You can now switch between game states by modifying the `m_GameState` variable. For example, you can set the game state to `EGameState::Exit` when the user presses a specific key.
## Conclusion

## 6. Exploring NeL with Snowballs

In this section, we'll guide you through the process of obtaining, building, and running the Snowballs demonstration game, which is part of the Ryzom Core Git repository. Snowballs is a small game that showcases NeL's capabilities and serves as a starting point for developers who wish to learn more about using NeL independently from Ryzom Core.
### 6.1 Getting the Ryzom Core Git Repository 
1. Install Git on your system if you haven't already. You can download it from [https://git-scm.com/](https://git-scm.com/) .
2. Open a command prompt or terminal and navigate to the directory where you want to clone the repository. 
3. Run the following command to clone the Ryzom Core repository:

```bash
git clone https://github.com/ryzom/ryzomcore.git
``` 
4. Once the cloning process is complete, navigate to the `ryzomcore` directory.
### 6.2 Configuring the Build with CMake and Enabling WITH_SNOWBALLS 
1. Install CMake on your system if you haven't already. You can download it from [https://cmake.org/download/](https://cmake.org/download/) . 
2. Create a new directory named `build` within the `ryzomcore` directory. 
3. Open a command prompt or terminal and navigate to the `build` directory. 
4. Run the following command to configure the build using CMake, enabling the `WITH_SNOWBALLS` configuration flag:

```graphql
cmake .. -DWITH_SNOWBALLS=ON
```
5. CMake will generate the necessary build files based on your system and the available compilers. If you encounter any issues or missing dependencies, refer to the troubleshooting section or consult the NeL documentation.
### 6.3 Running the Snowballs Demonstration Game 
1. Build the Snowballs project by running the following command within the `build` directory, or by using the generated build files with your preferred development environment:

```css
cmake --build .
``` 
2. Once the build is complete, navigate to the directory containing the Snowballs executable. This may vary depending on your system and build configuration. 
3. Run the Snowballs executable to start the demonstration game. 
4. Experiment with the Snowballs game to familiarize yourself with NeL's capabilities. Use this as a starting point for learning more about NeL and creating your own projects.

## 7. Creating a Blank NeL Game Project

In this section, we will guide you through the process of creating a blank NeL game project that displays a "Hello, World!" text message and renders some basic 3D shapes. This will help you understand how to set up a new NeL project and get started with development.
### 7.1 Setting Up the Project Directory Structure 
1. Create a new directory for your NeL game project, e.g., `MyNeLProject`. 
2. Inside the project directory, create the following subdirectories: `src`, `data`, and `build`.
### 7.2 Creating the Main Application Source File 
1. In the `src` directory, create a new C++ source file named `main.cpp`. 
2. Open `main.cpp` in your preferred text editor or IDE. 
3. Include the necessary NeL headers at the beginning of the file:

```cpp
#include <nel/misc/app_context.h>
#include <nel/misc/debug.h>
#include <nel/misc/path.h>
#include <nel/misc/config_file.h>
#include <nel/misc/event_listener.h>
#include <nel/misc/rgba.h>
#include <nel/3d/u_driver.h>
#include <nel/3d/u_text_context.h>
#include <nel/3d/u_shape_bank.h>
``` 
4. Create the main function and initialize the NeL application context:

```cpp
int main(int argc, char *argv[])
{
    NLMISC::CApplicationContext applicationContext;

    // Initialize the NeL driver, event listener, and other required components here.

    return 0;
}
```
5. Implement the initialization and main loop of your NeL game project, including the driver, event listener, and the rendering of the "Hello, World!" text message and basic 3D shapes. For detailed information on these components, refer to the NeL documentation and examples.
### 7.3 Configuring the Build with CMake 
1. In your project directory, create a new file named `CMakeLists.txt`. 
2. Open `CMakeLists.txt` in your preferred text editor or IDE.
3. Add the necessary CMake commands to configure the build of your NeL game project, specifying the required NeL libraries and their include paths. Consult the NeL documentation and examples for guidance on the specific commands and options to use.
### 7.4 Building and Running Your NeL Game Project 
1. Open a command prompt or terminal and navigate to the `build` directory within your project directory. 
2. Run the following command to configure the build using CMake:

```
Copy code
cmake ..
``` 
3. Build your NeL game project by running the following command within the `build` directory or by using the generated build files with your preferred development environment:

```css
cmake --build .
```
4. Once the build is complete, navigate to the directory containing the executable. This may vary depending on your system and build configuration.
5. Run the executable to start your NeL game project, which should display the "Hello, World!" text message and render basic 3D shapes.

---

## Initializing the NeL Driver
### Introduction

In this tutorial, we will guide you through the process of initializing the NeL driver for your Ryzom Core project. The driver is an essential component of NeL, as it handles graphics, input, and window management.
### Prerequisites

Before starting this tutorial, make sure you have set up a NeL game project as described in the [Creating a Blank NeL Game Project](https://chat.openai.com/chat/3fb565d5-ee9a-4675-bf39-54cdfaa656f6#creating-a-blank-nel-game-project)  section.
### Step-by-step Instructions 
1. **Include necessary headers:**  To initialize the NeL driver, you need to include the following headers in your source code:

```cpp
#include <nel/misc/app_context.h>
#include <nel/misc/debug.h>
#include <nel/3d/u_driver.h>
```

 
1. **Create an application context:**  Add the following code to your `main()` function to create an application context. This context helps manage global variables in NeL applications:

```cpp
NLMISC::CApplicationContext applicationContext;
```

 
1. **Create a driver instance:**  Use the `UDriver::createDriver` function to create a driver instance. Pass `0` as the first argument to use the default 3D API. The second argument should be `nullptr` if you don't have an existing window to use. The third argument should be `true` to enable window management:

```cpp
NL3D::UDriver *driver = nullptr;
driver = NL3D::UDriver::createDriver(0, nullptr, true);
```

 
1. **Check for driver creation errors:**  If the driver instance is not created successfully, display an error message and exit the application:

```cpp
if (!driver)
{
    nlerror("Unable to create a NeL driver.");
    return 1;
}
```

 
1. **Set up the display mode:**  Define the display mode by setting the width, height, and depth of the window:

```cpp
NL3D::UDriver::CMode mode;
mode.Width = 800;
mode.Height = 600;
mode.Depth = 32;
```

 
1. **Initialize the window:**  Call the `setDisplay()` method on the driver instance to create and initialize the window:

```cpp
driver->setDisplay(mode, 32, false, "My NeL Application");
```

 
1. **Handle driver initialization errors:**  If an error occurs during driver initialization, display an error message and exit the application:

```cpp
catch (const NLMISC::Exception &e)
{
    nlerror("NeL driver initialization error: %s", e.what());
    return 1;
}
```



Congratulations! You have successfully initialized the NeL driver. You can now move on to other tasks such as displaying text or rendering 3D shapes.

---


1. Add a new method called `initScene()` in your main application class to create the cube instance:

```cpp
NL3D::UInstance cubeInstance;

void initScene()
{
    // Load the cube model
    NL3D::UShape *cubeShape = Driver->createShape("cube.shape");
    cubeInstance = Driver->createInstance(cubeShape);

    // Set the cube position and scale
    cubeInstance.setPos(NLMISC::CVector(0.0f, 0.0f, 0.0f));
    cubeInstance.setScale(NLMISC::CVector(1.0f, 1.0f, 1.0f));
}
```

 
1. Add a new method called `releaseScene()` in your main application class to release the cube resources:

```cpp
void releaseScene()
{
    Driver->deleteInstance(cubeInstance);
}
```

 
1. Modify the `renderCube()` method to only render the cube:

```cpp
void renderCube()
{
    // Render the cube
    Driver->drawInstance(cubeInstance);
}
```

 
1. Call the `initScene()` method after initializing the driver and before entering the main rendering loop:

```cpp
initDriver();
initScene();
```

 
1. Call the `releaseScene()` method after exiting the main rendering loop and before releasing the driver:

```cpp
releaseScene();
releaseDriver();
```

 
1. Call the `renderCube()` method inside your main rendering loop, after clearing the screen and before displaying the "Hello, World!" text and swapping buffers:

```cpp
Driver->clearBuffers(NLMISC::CRGBA(0, 0, 0, 255));
renderCube();
displayHelloWorld();
Driver->swapBuffers();
```

 
1. The final `main()` function:

```cpp
int main(int argc, char *argv[])
{
    try
    {
        initDriver();
        initScene();

        while (!Driver->isWindowClosed())
        {
            Driver->clearBuffers(NLMISC::CRGBA(0, 0, 0, 255));
            renderCube();
            displayHelloWorld();
            Driver->swapBuffers();
        }

        releaseScene();
        releaseDriver();
    }
    catch (const NLMISC::Exception &e)
    {
        nlerror("Caught exception: %s", e.what());
        return EXIT_FAILURE;
    }

    return EXIT_SUCCESS;
}
```

---

1. Creating a Blank NeL Game Project
7.1. Setting Up the Project
- Create a new C++ project
- Add NeL and its dependencies to the include and library paths
- Configure the project to link against NeL libraries

7.2. Basic NeL Application Structure
7.2.1. Initializing the NeL Driver
- Select the appropriate driver for the platform (e.g., OpenGL, Direct3D)
- Create a window and set up the driver with desired display settings
- Handle errors and exceptions during initialization

7.2.2. Main Rendering Loop
     - Create a while loop that continues until the window is closed
     - Clear the screen and swap buffers at each iteration
     - Handle user input and other game logic within the loop

 7.2.3. Displaying "Hello, World!" Text
     - Load a font and create a text context
     - Render the text on screen using the text context and the NeL driver

 7.2.4. Rendering Basic 3D Shapes
     - Load and create 3D shapes (e.g., a cube) using NeL's UShape and UInstance classes
     - Set up the camera and projection matrix
     - Render the shapes in the main rendering loop

 7.2.5. Cleaning Up Resources
     - Release all resources and instances created during the application
     - Handle errors and exceptions during cleanup

---

# Initializing the NeL Driver

In this section, we will cover how to initialize the NeL driver, create a window, and set up the desired display settings.
## Setting up the Project

Before starting, make sure you have set up the project correctly, added NeL and its dependencies to the include and library paths, and configured the project to link against NeL libraries.
## Source Code

Here's the complete source code for initializing the NeL driver:

```cpp
#include <nel/misc/app_context.h>
#include <nel/misc/debug.h>
#include <nel/misc/path.h>
#include <nel/misc/file.h>
#include <nel/misc/config_file.h>
#include <nel/3d/u_driver.h>
#include <nel/3d/u_text_context.h>
#include <nel/3d/u_shape_bank.h>

using namespace std;
using namespace NLMISC;
using namespace NL3D;

// Main function
int main(int argc, char *argv[])
{
    // Create the application context
    CApplicationContext applicationContext;

    // Initialize the driver
    UDriver *driver = nullptr;

    try
    {
        driver = UDriver::createDriver(0, nullptr, true);
        if (!driver)
        {
            nlerror("Unable to create a NeL driver.");
            return 1;
        }

        // Set up the display mode
        UDriver::CMode mode;
        mode.Width = 800;
        mode.Height = 600;
        mode.Depth = 32;

        // Initialize the window
        driver->setDisplay(mode, 32, false, "NeL Hello World");
    }
    catch (const Exception &e)
    {
        nlerror("NeL driver initialization error: %s", e.what());
        return 1;
    }

    // Main rendering loop
    while (!driver->AsyncDownloader->isTerminated() && !driver->AsyncTextureUploader->isTerminated() && !driver->Exit)
    {
        // Clear the screen
        driver->clearBuffers();

        // Swap buffers
        driver->swapBuffers();
    }

    // Release the driver
    delete driver;

    return 0;
}
```

---

## Displaying "Hello, World!" and Rendering Basic 3D Shapes

This tutorial will guide you through the process of displaying a "Hello, World!" message and rendering basic 3D shapes using NeL in your blank game project.

### Prerequisites

Before proceeding, make sure you have completed the steps in sections 7.1 through 7.4, ensuring that you have set up the project directory structure, created the main application source file, configured the build with CMake, and built your NeL game project.

### Displaying "Hello, World!" Text

To display a "Hello, World!" text message on the screen, you will need to use the NeL text rendering classes. Here's a step-by-step implementation:
1. Include the required headers at the top of your main application source file:

```cpp
#include <nel/misc/app_context.h>
#include <nel/misc/debug.h>
#include <nel/misc/path.h>
#include <nel/3d/u_driver.h>
#include <nel/3d/u_text_context.h>
```

 
1. Add a new method called `displayHelloWorld()` in your main application class:

```cpp
void displayHelloWorld()
{
    // Get the text context
    NL3D::UTextContext *textContext = Driver->createTextContext(NLMISC::CPath::lookup("font.packed"));

    // Set the text color and font size
    textContext->setColor(NLMISC::CRGBA(255, 255, 255));
    textContext->setFontSize(18);

    // Set the text position on the screen
    textContext->setHotSpot(NL3D::UTextContext::BottomLeft);
    textContext->setPos(0.05f, 0.05f);

    // Display the text
    textContext->printAt(0, "Hello, World!");

    // Release the text context
    Driver->deleteTextContext(textContext);
}
```

 
1. Call the `displayHelloWorld()` method inside your main rendering loop, after clearing the screen and before swapping buffers:

```cpp
Driver->clearBuffers(NLMISC::CRGBA(0, 0, 0, 255));
displayHelloWorld();
Driver->swapBuffers();
```

### Rendering Basic 3D Shapes

To render basic 3D shapes, you will need to create and manipulate 3D models using NeL classes. In this example, we will render a simple cube:
1. Include the required headers at the top of your main application source file:

```cpp
#include <nel/3d/u_shape.h>
#include <nel/3d/u_instance.h>
```

 
1. Add a new method called `renderCube()` in your main application class:

```cpp
void renderCube()
{
    // Load the cube model
    NL3D::UShape *cubeShape = Driver->createShape("cube.shape");
    NL3D::UInstance cubeInstance = Driver->createInstance(cubeShape);

    // Set the cube position and scale
    cubeInstance.setPos(NLMISC::CVector(0.0f, 0.0f, 0.0f));
    cubeInstance.setScale(NLMISC::CVector(1.0f, 1.0f, 1.0f));

    // Render the cube
    Driver->drawInstance(cubeInstance);

    // Release the cube resources
    Driver->deleteShape(cubeShape);
    Driver->deleteInstance(cubeInstance);
}
```

 
1. Call the `renderCube()` method inside your main rendering loop, after clearing the screen and before displaying the "Hello, World!" text and swapping buffers:

```cpp
Driver->clearBuffers(NLMISC::CRGBA(0, 0, 0, 255));
renderCube();
displayHelloWorld();
Driver->swapBuffers();
```

With these changes, your NeL game project should now display a "Hello, World!" text message on the screen and render a simple 3D cube. You can expand on this code to display more text or render additional 3D shapes as needed.

---