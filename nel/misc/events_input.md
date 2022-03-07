---
title: Events and Managing Inputs
description: 
published: true
date: 2022-03-07T10:53:52.256Z
tags: 
editor: markdown
dateCreated: 2022-03-07T10:53:39.022Z
---

## Events and Managing Input

NeL provides a sophisticated yet easy to use event system to provide your application with a variety of events. The event system is comprised of four primary components:

* Events
* Event Listeners
* Event Emitters
* The Event Server

### Events

Events are all based upon the *CEvent* class and have a unique ID using the *CClassId* interface. The header *nel/misc/events.h* has a full listing of available events and the event hierarchy and their corresponding unique IDs.

### Event Listeners

Event listeners are classes that implement the IEventListener class. The interface defines the basic callback mechanism necessary for the event server to distribute events appropriately. Their implementation is fairly straight-forward and dependent upon your needs. Here's a brief example:

```c++
class CMyEventListener : public IEventListener
{
	virtual void operator ()(const CEvent& event)
	{
		CEventChar ec = (CEventChar &) event; // here we know that we receive a CEventChar event
		printf("%c", ec.Char);
	}
}
```

You can see that the event listener interface requires the operator overload for callbacks. In this example we have assumed that the event is a *CEventChar* event.

In addition to the simple interface the NeL framework also provides an asynchronus event listener class called *CEventAsyncListener*. This handy utility class allows you to receive events through it and then make checks within your code on-demand. Rather than writing an event listener based on the interface that gets called at the emitting of an event you can check with the asynchronus listener at various points in your code.

```c++
int main(void)
{
	bool running = true;
	// perform some setup
	// ...

	// Create a new async listener.
	NLMISC::CEventListenerAsync asyncEventListener;

	// Tell it to register itself with the event server.
	asyncEventListener.addToServer(eventServer);

	// main game loop.
	while(running)
	{
		// some logic
		//...

		// Watch for ESC to be pushed and
		// signal the end of the game
		if(asyncEventListener.isKeyPushed(KeyESCAPE))
			running=false;
	}

	// shutting down the listener.
	asyncEventListener.removeFromServer(eventServer);

	// shut down the rest of the game.
	// ...
}
```

This listener implementation only has five methods of interest to users since it focuses on keyboard input:

* *addToServer* - this method takes an event server as an argument and adds itself to this server.
* *removeFromServer* - this method takes an event server as an argument and removes itself from this server. 
* *isKeyDown* - this method checks to see if the specified key (see the *TKey* enum) is currently down.
* *isKeyPushed* - this method checks to see if the specified key has been pushed, the default (which can be overriden) is to only check for keys that have been pushed and released.
* *reset* - this method resets the "down" states stored within this listener.

### Event Emitters
Event emitters are the systems that perform the low level work of getting input and information from the OS or hardware and then providing it to the event server. Event emitters are based upon the IEventEmitter interface. Typically developers using NeL will not need to author event emitters as the framework already has implementations of the most commonly used input methods.

### The Event Server
The Event Server is at the heart of the event system within NeL.

TODO

### Working With Events
ddd

#### Keyboard Input
todo

#### Mouse Input
todo

#### Game Device Input
todo

### Customizing the Event System
ddd

[Source](https://web.archive.org/web/20100511090441/http://www.opennel.org/confluence/display/~mattr/MtrNelManualNotes)