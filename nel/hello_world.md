---
title: Create a Hello World sample application
description: An introduction to NeL programming
published: true
date: 2023-03-24T09:46:54.071Z
tags: 
editor: markdown
dateCreated: 2022-03-07T02:32:57.317Z
---

A very minimal client example can be created that will print the text *"Hello, World!"* in the upper left of the screen.

This tutorial assumes you've already succeeded in [building the NeL source code](./..).

# Create a new CMake project

Create a new **CMakeLists.txt** file in the **personal** folder of the code repository. This file contains the settings used to generate the application executable.

## CMakeLists.txt

```
TODO: Write CMake file here
```

<!-- The program expects to be run from the Snowballs bin directory (it needs a font from the data directory, as well as a bunch of DLLs.)

Using Windows, create a console application in Visual Studio and conform to the helloworld.cpp code below. It is worth noting that if you create a windows app rather than a console app, you will have a number of problems with multiple defined symbols during linking. Make sure that run time type identification is turned on in your build settings.

On Unix systems, you can easily compile the code below with a command similar to this (assuming nel-config is within your $PATH, and pointing to a properly installed NeL):

```
g++ `nel-config --libs` `nel-config --cflags` helloworld.cpp -o helloworld
``` -->

From the build folder, using your console terminal, reconfigure CMake with the additional `-DWITH_PERSONAL=ON` build setting.

```
cmake -DWITH_PERSONAL=ON ..
```

Or use the CMake GUI to add the option.

> TODO: Add image here
{.is-danger}

# Add a new C++ source file

Create the following new **hello_world.cpp** source code file in the same folder.

> TODO: Describe what this source file does here
{.is-danger}

## hello_world.cpp

```
#include <nel/misc/types_nl.h>

#include <nel/3d/u_driver.h>
#include <nel/3d/u_text_context.h>

using namespace std;
using namespace NLMISC;
using namespace NL3D;

// The 3d driver
UDriver *Driver = NULL;
// This variable is used to display text on the screen
UTextContext *TextContext = NULL;
// true if you want to exit the main loop
bool  NeedExit = false;

int main(int argc, char **argv)
{
    // Create a driver
    Driver = UDriver::createDriver();
    nlassert(Driver);

    // Create the window with config file values
    Driver->setDisplay(UDriver::CMode(640, 480, 32));

    // Create a Text context for later text rendering
    TextContext = Driver->createTextContext("data/n019003l.pfb");
    nlassert(TextContext);

    while ((!NeedExit) && Driver->isActive())
    {
        // Clear all buffers
        Driver->clearBuffers(CRGBA (0, 0, 0));

        // Display a text on the screen
        TextContext->setHotSpot(UTextContext::TopLeft);
        TextContext->setColor(CRGBA(255, 255, 255, 255));
        TextContext->setFontSize(14);
        TextContext->printfAt(0.01f, 0.99f, "Hello, World!");

        // Swap 3d buffers
        Driver->swapBuffers();

        // Pump user input messages
        Driver->EventServer.pump();

        // Manage the keyboard
        if (Driver->AsyncListener.isKeyDown(KeySHIFT)
            && Driver->AsyncListener.isKeyDown(KeyESCAPE))
        {
            // Shift Escape -> quit
            NeedExit = true;
        }
    }
}
```

Regenerate the build projects using CMake from your console terminal, or by clicking **Generate** in the CMake GUI.

```
cmake ..
```

# Build and run the project

Open the build project using Visual Studio on Windows and build the solution, or simply run `make` on Linux.

Add the **data/n019003l.pfb** font file [from the Snowballs data](https://cdn.ryzom.dev/pub/assets/snowballs-data-20030801.zip) into a new **data** folder in the same folder that holds the **nel_hello_world** executable.

Run the **hello_world** executable. It will open a new window with *"Hello, World!"* printed in the upper left of the screen. You can close it using **SHIFT+ESC**.

> TODO: Add screenshot here
{.is-danger}

# What's next

* [Fork NeL on GitHub](https://github.com/ryzom/ryzomcore/issues), create your own working branch, and write your own game, or [play the Snowballs demo game](./snowballs)!
* Find more tutorials and reference guides under each NeL library section in the [NeL documentation](./..).