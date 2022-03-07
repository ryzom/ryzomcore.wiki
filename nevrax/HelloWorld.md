---
title: A Sample Hello World Client
description: 
published: true
date: 2022-03-07T08:39:57.513Z
tags: 
editor: markdown
dateCreated: 2022-03-06T22:10:30.141Z
---

> Archived copy. Do not update.
{.is-danger}

A very minimal client example can be created that will print the text "Hello, World!" in the upper left of the screen. The program expects to be run from the Snowballs bin directory (it needs a font from the data directory, as well as a bunch of the dll's).  
  
Create a console application in Visual Studio and conform to the following code. It is worth noting that if you create a windows app rather than a console app, you will have a number of problems with multiple defined symbols during linking. Make sure that run time type identification is turned on in your build settings.

```
#include <nel/misc/types_nl.h>

#include <nel/3d/u_driver.h>
#include <nel/3d/u_text_context.h>

using namespace std;
using namespace NLMISC;
using namespace NL3D;

// The 3d driver
UDriver        *Driver = NULL;
// This variable is used to display text on the screen
UTextContext   *TextContext = NULL;
// true if you want to exit the main loop
bool            NeedExit = false;

int main(int argc, char **argv)
{
    // Create a driver
    Driver = UDriver::createDriver();
    nlassert(Driver);

    // Create the window with config file values
    Driver->setDisplay (UDriver::CMode(640, 480, 32));

    // Create a Text context for later text rendering
    TextContext = Driver->createTextContext ("data/n019003l.pfb");
    nlassert(TextContext);

    while ((!NeedExit) && Driver->isActive())
    {
        // Clear all buffers
        Driver->clearBuffers (CRGBA (0, 0, 0));

        // Display a text on the screen
        TextContext->setHotSpot (UTextContext::TopLeft);
        TextContext->setColor (CRGBA(255, 255, 255, 255));
        TextContext->setFontSize (14);
        TextContext->printfAt (0.01f, 0.99f, "Hello, World!");

        // Swap 3d buffers
        Driver->swapBuffers ();

        // Pump user input messages
        Driver->EventServer.pump();

        // Manage the keyboard
        if (Driver->AsyncListener.isKeyDown (KeySHIFT)
        && Driver->AsyncListener.isKeyDown (KeyESCAPE))
        {
            // Shift Escape -> quit
            NeedExit = true;
        }
    }
}
```