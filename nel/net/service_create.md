---
title: How to create a service
description: 
published: true
date: 2022-03-08T08:15:18.342Z
tags: 
editor: markdown
dateCreated: 2022-03-08T06:55:34.843Z
---

The heart and power of the NeL network module is layer five, Unified Networking. This is the delivered framework providing functionality for server-to-server communication as well as the necessary functionality to participate in a NeL Network Services (or NeLNS) shard. The NeLNS services will be discussed in detail in future chapters but the one service that will is critically important to this chapter is the Naming Service, or NS. The Naming Service provides a universal lookup system for the unified network classes, it allows you as a service developer to programmatically find other services within your shard by name.

A service is set of functionalities provided by a server. The class `NLNET::IService` is the base class of all services. This class can be found in the file *nel/src/net/service.cpp* and *nel/include/nel/net/service.h*

The `NLNET::IService` skeleton automatically performs the basic functionalities of any service, such as registration to the Naming Service, server start-up and shutdown, argument and config file parsing. The `NLNET::IService` base class is located in NeL, but the service applications are located in /code/nelns.

A shard is a set of services and contains standard services (that are in */code/nelns*) and your services.  

To create a shard you must have at least the naming\_service running, other services are optional but should be launched as well.

All services try to connect to the *admin\_executor\_service* on the localhost so you should run it on every server to prevent this connection from failing (services retry to connect to the *admin\_executor\_service* evenly). You can launch the *admin\_service* if you want to use the admin system. You can launch the *login\_service* and *welcome\_service* if you want to use client authentification.

## How to create a user-defined service?

* Create a class inherited from `NLNET::IService`.
* Create an array of callbacks. 
  Example:
  ```c++
  void cbPing(CMessage &msgin, const std::string &serviceName, uint16 sid)
  {
      // Process the ping message
  }
  
  TUnifiedCallbackItem CallbackArray[] =
  {
      { "PING", cbPing }
  };
  ```

* Reimplement the methods `init()`, `update()` and `release() `of the class if you need to (optional).

  After each call to `update()`, the service will update all network connections (and call your callbacks), check if config files have changed and flush buffers of outgoing data.

* Add in your source file the `NLNET\_SERVICE\_MAIN` line, with the following arguments:
  * The name of your class (or `NLNET::IService` if you do not inherit from it.) *(\*)*
  * The short name of your service (for example *"PS"* for ping service.)
  * Its long name (for example *"ping\_service"* for ping service.) *(\*\*)*
  * The chosen port number (set it to 0 for "auto-assigned by the naming service")
  * The callback array
  Example:
  ```c+++
  NLNET_SERVICE_MAIN(CMyService, "MS", "my_service", 0, CallbackArray);
  ```

> *(\*)* If your service does nothing other than calling your callbacks, i.e. `init()`, `update()` and `release()` are empty, you don't need to create a new class: you can use `NLMISC::IService` directly and write `NLMISC::IService` instead of `CMyService`.
{.is-info}

> *(\*\*)* The long name is used to find the config file. If the long name is *"ping\_service"* the service will try to open the config file named *"ping\_service.cfg"*
{.is-info}

Example: *my\_service.cfg*:

```c++
NSHost = "itsalive.nevrax.org";
NSPort = 50000;
```

## Update rules

Use the `setUpdateTimeout()` to set the quantum of time use for the network update. You are absolutely certain that your update() function will not be called before this amount of time.

If you set the update time-out value higher than 0, all messages in queue will be processed until the time becomes greater than the time-out, before calling the user `update()`.

If you set the update time-out value to 0, all messages in queue will be processed once before calling the user `update()`.

If you set the update time-out value to -1, only one message will be process once before calling the user `update()`.

The default time-out is 100ms, therefore the `update()` function of your service will be called every 100ms or so.

## Examples

See the NeL NS services source code for examples on how to create a class inherited from `NLMISC::IService`.

> Note that some NeL NS services use an older IService class and it's normal because these services are special. All your services should use the layer 5 IService, and if not, you should know exactly how to deal with that.
{.is-info}

See also the *net\_layer5* samples in the *nel/samples/net\_layer5* directory.

Take a look on the *nel/include/nel/net/service.h* and *nel/include/nel/net/unified\_network.h* header for more information about methods.