---
title: Tutorial NeL Part 2
description: 
published: true
date: 2023-03-18T02:04:04.403Z
tags: 
editor: markdown
dateCreated: 2023-03-18T02:03:07.327Z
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



This code initializes the NeL driver, sets up the display mode, creates a window, and runs a basic rendering loop that clears the screen and swaps buffers. The window will be closed when the user closes it.

# Displaying "Hello, World!" Text in NeL

In this tutorial, we will cover how to display "Hello, World!" text on the screen using the NeL engine. This will involve loading a font, creating a text context, and rendering the text on screen using the text context and the NeL driver.
## Prerequisites

Before starting this tutorial, make sure you have completed the following steps: 
1. Set up a NeL game project as described in the [Creating a Blank NeL Game Project](https://chat.openai.com/chat/3fb565d5-ee9a-4675-bf39-54cdfaa656f6#creating-a-blank-nel-game-project)  section. 
2. Initialize the NeL driver as described in the [Initializing the NeL Driver](https://chat.openai.com/chat/3fb565d5-ee9a-4675-bf39-54cdfaa656f6#initializing-the-nel-driver)  section.
## Source Code

Here's the complete source code for displaying "Hello, World!" text in a NeL project:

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

    // Load a font and create a text context
    UTextContext *textContext = driver->createTextContext("n019003l.pfb");
    if (!textContext)
    {
        nlerror("Failed to create text context.");
        delete driver;
        return 1;
    }

    // Set the font size and color
    textContext->setFontSize(24);
    textContext->setColor(CRGBA(255, 255, 255));

    // Main rendering loop
    while (!driver->AsyncDownloader->isTerminated() && !driver->AsyncTextureUploader->isTerminated() && !driver->Exit)
    {
        // Clear the screen
        driver->clearBuffers();

        // Render the text on screen
        textContext->printAt(driver, 0.5f, 0.5f, "Hello, World!");

        // Swap buffers
        driver->swapBuffers();
    }

    // Release resources
    delete textContext;
    delete driver;

    return 0;
}
```



This code initializes the NeL driver, sets up the display mode, creates a window, loads a font, and creates a text context. The text context is used to render "Hello, World!" text on the screen within the main rendering loop. The window will be closed when the user closes it.


---

# Rendering Basic 3D Shapes in NeL

In this tutorial, we will cover how to render basic 3D shapes in a NeL project. This will involve loading and creating 3D shapes using NeL's UShape and UInstance classes, setting up the camera and projection matrix, and rendering the shapes in the main rendering loop.
## Prerequisites

Before starting this tutorial, make sure you have completed the following steps: 
1. Set up a NeL game project as described in the [Creating a Blank NeL Game Project](https://chat.openai.com/chat/3fb565d5-ee9a-4675-bf39-54cdfaa656f6#creating-a-blank-nel-game-project)  section. 
2. Initialize the NeL driver as described in the [Initializing the NeL Driver](https://chat.openai.com/chat/3fb565d5-ee9a-4675-bf39-54cdfaa656f6#initializing-the-nel-driver)  section.
## Source Code

Here's the complete source code for rendering basic 3D shapes in a NeL project:

```cpp
#include <nel/misc/app_context.h>
#include <nel/misc/debug.h>
#include <nel/misc/path.h>
#include <nel/misc/file.h>
#include <nel/misc/config_file.h>
#include <nel/3d/u_driver.h>
#include <nel/3d/u_text_context.h>
#include <nel/3d/u_shape_bank.h>
#include <nel/3d/u_instance.h>
#include <nel/3d/u_camera.h>
#include <nel/3d/u_scene.h>

using namespace std;
using namespace NLMISC;
using namespace NL3D;

// Function to create a cube shape
UShape createCube(UDriver *driver)
{
    // [Add the code to create a cube shape]
}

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
        driver->setDisplay(mode, 32, false, "NeL 3D Shapes");
    }
    catch (const Exception &e)
    {
        nlerror("NeL driver initialization error: %s", e.what());
        return 1;
    }

    // Create a scene
    UScene *scene = driver->createScene(true);
    if (!scene)
    {
        nlerror("Failed to create scene.");
        delete driver;
        return 1;
    }

    // Create a cube shape
    UShape cubeShape = createCube(driver);

    // Create a cube instance
    UInstance cubeInstance = scene->createInstance(cubeShape);
    if (!cubeInstance.isValid())
    {
        nlerror("Failed to create cube instance.");
        delete driver;
        return 1;
    }

    // Set up the camera
    UCamera camera = scene->getCam();
    camera.setTransformMode(UTransformable::DirectMatrix);
    camera.setPerspective(fovInDegrees, aspectRatio, nearPlane, farPlane);
    camera.setMatrix(matrixToPlaceCamera);

    // Main rendering loop
    while (!driver->AsyncDownloader->isTerminated() && !driver->AsyncTextureUploader->isTerminated() && !driver->Exit)
    {
        // Clear the screen
        driver->clearBuffers();

        // Update the scene
        scene->animate(TAnimationTime(CTime::ticksToSecond(CTime::getPerformanceTime())));

        // Render the scene
        scene->render();

        // Swap buffers
```

---

## Displaying "Hello, World!" Text in NeL
### Introduction

In this tutorial, we will show you how to display "Hello, World!" text on the screen in a NeL project. This involves loading a font, creating a text context, and rendering the text using the NeL driver.
### Prerequisites

Before starting this tutorial, make sure you have completed the following steps: 
1. Set up a NeL game project as described in the [Creating a Blank NeL Game Project](https://chat.openai.com/chat/3fb565d5-ee9a-4675-bf39-54cdfaa656f6#creating-a-blank-nel-game-project)  section. 
2. Initialize the NeL driver as described in the [Initializing the NeL Driver](https://chat.openai.com/chat/3fb565d5-ee9a-4675-bf39-54cdfaa656f6#initializing-the-nel-driver)  section.
### Step-by-step Instructions 
1. **Include necessary headers:**  Add the following headers to your source code to handle text rendering in NeL:

```cpp
#include <nel/3d/u_text_context.h>
```


1. **Load a font

Person: 
- I received up to Prerequisites of the Hello world tutorial, please resume

ChatGPT: 
- Before starting this tutorial, make sure you have completed the following steps: 
1. Set up a NeL game project as described in the [Creating a Blank NeL Game Project](https://chat.openai.com/chat/3fb565d5-ee9a-4675-bf39-54cdfaa656f6#creating-a-blank-nel-game-project)  section. 
2. Initialize the NeL driver as described in the [Initializing the NeL Driver](https://chat.openai.com/chat/3fb565d5-ee9a-4675-bf39-54cdfaa656f6#initializing-the-nel-driver)  section.
### Step-by-step Instructions 
1. **Include necessary headers:**  Add the following headers to your source code to handle text rendering in NeL:

```cpp
#include <nel/3d/u_text_context.h>
```

 
1. **Load a font:**  Load a font file (TTF or Type 1 format) from the filesystem using the `loadFont` method of the `UTextContext` class:

```cpp
std::string fontPath = "path/to/your/font.ttf";
uint fontSize = 18;
NL3D::UTextContext *textContext = nullptr;
textContext = driver->createTextContext(fontPath, fontSize);
```

 
1. **Check for font loading errors:**  If the font cannot be loaded, display an error message and exit the application:

```cpp
if (!textContext)
{
    nlerror("Unable to load font.");
    delete driver;
    return 1;
}
```

 
1. **Set the text to display:**  Set the text to display using the `setText` method of the `UTextContext` class:

```cpp
textContext->setText("Hello, World!");
```

 
1. **Set the text position and color:**  Specify the position and color of the text using the `setHotSpot` and `setColor` methods of the `UTextContext` class:

```cpp
textContext->setHotSpot(NL3D::UTextContext::BottomLeft);
textContext->setColor(NL3D::CRGBA(255, 255, 255));
```

 
1. **Render the text:**  In your main rendering loop, call the `render` method of the `UTextContext` class to draw the text on the screen:

```cpp
textContext->render(driver, 10, 10);
```



Congratulations! You have successfully displayed "Hello, World!" text on the screen in your NeL project.