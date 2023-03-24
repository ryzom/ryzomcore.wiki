---
title: Create a Hello World sample application
description: An introduction to NeL programming
published: true
date: 2023-03-24T10:13:42.471Z
tags: 
editor: markdown
dateCreated: 2022-03-07T02:32:57.317Z
---

Bla bla goes here.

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

## Source code

At this point, you should have set up a personal NeL project, configured CMake, initialized the NeL 3D driver, opened a blank window, and implemented a basic game loop. We will now build upon this foundation to set up the text renderer.

Here's the complete source of the tutorial project so far.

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