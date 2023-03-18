---
title: Tutorial NeL Part 2
description: 
published: true
date: 2023-03-18T02:07:21.914Z
tags: 
editor: markdown
dateCreated: 2023-03-18T02:03:07.327Z
---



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