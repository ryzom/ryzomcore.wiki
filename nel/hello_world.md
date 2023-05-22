---
title: Create a Hello World sample application
description: An introduction to NeL programming
published: true
date: 2023-05-22T22:14:29.605Z
tags: 
editor: markdown
dateCreated: 2022-03-07T02:32:57.317Z
---

Now that we've set up our [new personal project](./new_project), and written [the main game loop](./main_game_loop), we're ready to add a NeL 3D text context and write *"Hello, World!"* in the center of the screen.

> TODO: This tutorial is pending developer review.
{.is-danger}

<!-- 
# Build and run the project

Open the build project using Visual Studio on Windows and build the solution, or simply run `ninja` on Linux.

Add the **data/n019003l.pfb** font file [from the Snowballs data](https://cdn.ryzom.dev/pub/assets/snowballs-data-20030801.zip) into a new **data** folder in the same folder that holds the **nel_hello_world** executable.

Run the **my_game** executable. It will open a new window with *"Hello, World!"* printed in the upper left of the screen. You can close it using **SHIFT+ESC**.
 -->
<!-- TODO: Add screenshot here -->

## Add necessary headers and member variables

First, open the `main.cpp` file in your `ryzomcore/personal` project folder, and include the necessary headers:

```cpp
#include <nel/3d/u_text_context.h>
```

Then, add a member variable for the text renderer to the game class.

```cpp
class CMyGame : public IEventListener
{
public:
  // ...
private:
  // Graphics driver
  NL3D::UDriver *m_Driver;
  NL3D::UTextContext *m_TextContext;
  
  bool m_CloseWindow;
};
```


## Initialize the text renderer

In the constructor method, initialize the text renderer using the `createTextContext()` method of the `NL3D::UDriver` class.

```cpp
CMyGame::CMyGame()
    : m_CloseWindow(false)
{
	// Initialize the NeL driver, and other required components here

	// Create the graphics driver
  // ...
  
  // Initialize the text renderer
  m_TextContext = m_Driver->createTextContext("../../ryzom/tools/leveldesign/master/n019003l.pfb"); // Note: This file path is relative to the `ryzomcore/build/bin` directory
  if (!m_TextContext)
  {
    nlerror("Failed to create text renderer");
    return;
  }
  m_TextContext->setFontSize(24);
  
  // Add event listeners
  // ...
}
```

Here, the `createTextContext()` function takes a single parameter, which is the font file to use for rendering text. You should replace *"../../ryzom/tools/leveldesign/master/n019003l.pfb"* with the path to your desired font file.
The `setFontSize()` method sets the font size for the text renderer.


## Release the text renderer

In the destructor, release the text renderer.

```cpp
CMyGame::~CMyGame()
{
	// Delete the text renderer
	m_Driver->deleteTextContext(m_TextContext);

	// Release the driver's resources
  // ...
}
```


## Render the text

In the `run()` method, update the text renderer and display the "Hello, World!" message on the screen.

```cpp
void CMyGame::run()
{
  // Main game loop
  while (m_Driver->isActive() && !m_CloseWindow)
  {
		// Update window messages
    // ...

    // Clear the screen
    m_Driver->clearBuffers(NLMISC::CRGBA(0, 0, 128));

    // Update the text renderer
    m_TextContext->setHotSpot(NL3D::UTextContext::MiddleMiddle);
    m_TextContext->setColor(NLMISC::CRGBA(255, 255, 255));
    m_TextContext->printfAt(0.5f, 0.5f, "Hello, World!");

    // Swap buffers
    // ...
  }
}
```



Here, the `setHotSpot()` method defines the anchor point for the text, and the `setColor()` method sets the color of the text. The `printfAt()` method renders the text on the screen at the specified x and y coordinates. In this case, the coordinates are (0.5, 0.5), which corresponds to the center of the screen.
## Test the application

Compile and run your project. You should see the "Hello, World!" message displayed in the center of the screen.
## Complete source code

Here is the complete source code for the tutorial project:

```cpp
#include <nel/misc/types_nl.h>
#include <nel/misc/app_context.h>
#include <nel/misc/debug.h>
#include <nel/3d/u_driver.h>
#include <nel/misc/event_listener.h>
#include <nel/3d/u_text_context.h>
#include <nel/misc/path.h>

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
	NL3D::UTextContext *m_TextContext;

	bool m_CloseWindow;
};

// Initialize game resources
CMyGame::CMyGame()
	: m_CloseWindow(false)
{
	// Initialize the NeL driver, and other required components here

	// Create the graphics driver
	m_Driver = NL3D::UDriver::createDriver();
	if (!m_Driver)
	{
		nlerror("Failed to create driver");
		return;
	}

	// Initialize the text renderer
	m_TextContext = m_Driver->createTextContext("../../ryzom/tools/leveldesign/master/n019003l.pfb"); // Note: This file path is relative to the `ryzomcore/build/bin` directory
	if (!m_TextContext)
	{
		nlerror("Failed to create text renderer");
		return;
	}
	m_TextContext->setFontSize(24);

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
	// Delete the text renderer
	m_Driver->deleteTextContext(m_TextContext);

	// Release the driver's resources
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

		// Update the text renderer
		m_TextContext->setHotSpot(NL3D::UTextContext::MiddleMiddle);
		m_TextContext->setColor(NLMISC::CRGBA(255, 255, 255));
		m_TextContext->printfAt(0.5f, 0.5f, "Hello, World!");

		// Swap buffers
		m_Driver->swapBuffers();
	}
}

// Handle events
void CMyGame::operator()(const CEvent &event)
{
	// Handle event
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

<!-- At this point, you have successfully set up a text renderer and displayed a "Hello, World!" message on the screen. -->

<!-- You can now continue to build upon this foundation by exploring additional features of Ryzom Core and NeL, such as:

* [Loading and displaying 3D models](./load_3d_models)
* [Adding user input controls](./input_controls)
* [Implementing a basic physics system](./basic_physics)
* [Creating a basic terrain system](./terrain_system)
* [Adding sound and music](./sound_music)

These topics will help you expand your knowledge of Ryzom Core and NeL, enabling you to create more advanced

-->

# What's next

* [Fork NeL on GitHub](https://github.com/ryzom/ryzomcore/issues), create your own working branch, and write your own game, or [play the Snowballs demo game](./snowballs)!
* Have a look at the [complete list of NeL tutorials](./tutorials).

<!-- * Find more tutorials and reference guides under each NeL library section in the [NeL documentation](./). -->