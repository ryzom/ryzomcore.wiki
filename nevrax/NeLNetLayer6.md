---
title: Net Layer 6 aka Module Layer
description: 
published: true
date: 2022-03-07T09:17:59.997Z
tags: 
editor: markdown
dateCreated: 2022-03-07T09:17:59.997Z
---

# What is it ?

  
Modules are C++ objects that provides facilities for object oriented messaging between each other.  
  

# Quick start

  
If you want to learn module quickly, the best starting point is in the unit test directory. Head to C:\\nevrax\\code\\nel\\tools\\nel\_unit\_test\\net\_ut and open the module\_test.cpp file.  
There, you will find an almost exhaustive test of the module layer.  
  

# Overview

  
Basically, module layer is composed of some interfaces:  
\* **IModule**: the module itself interface  
\* **IModuleProxy**: the interface of a module seen from another module  
\* **IModuleManager**: the safe singleton module manager used to create, delete and update modules (and more)  
\* **IModuleSocket**: an interface where module can be plugged in.  
\* **IModuleGateway**: an interface to objects that interconnect module.  
  

# IModule

  
The **IModule** interface is partly implemented in **CModuleBase** and it is the class that you MUST derive from to build you module (if you derive directly from IModule, you will be in .ig trouble).  
Your module must implement (even if empty) a number of virtuals to receive message and event about the application and module discovering.  
To ease the creation of simple module, there are template classes that provide empty implementation for all the virtual (this class are in include/nel/net/module\_builder\_parts.h).  
  
As a start point, the most important virtuals are IModule

onModuleUp(IModuleProxy \*moduleProxy), IModuleonModuleDown(IModuleProxy \*moduleProxy) that warn your module about other module begin accessible or not. On the moduleProxy, you can then invoke sendModuleMessage(IModule \*sender, CMessage message) to send a message to the module.  
  
To make two modules visible to each other, they need to be plugged in gateway socket interface. Then if the two modules are plugged in two different gateways, these gateways need to be connected.  
  

# Module Socket

  
**IModuleSoclet** is an interface implemented by the NeL layer 6 that are used to plug module in. Each socket in a process must have a unique name (for gateway socket, it is the name of the gateway module).  
A module can be plugged into any number of socket, but only once in the same socket.  
A socket can accept any number of module.  
for now, the only usage of socket is by gateway, but one can image to build another system that accept modules (e.g an interceptor between module and gateway).  
  

# Module Gateways

  
**IModuleGateway** is implemented by 2 modules, namely StandardGateway and LocalGateway. LocalGateway is just a simple testing gateway that don't implement the entire gateway interface and that should not be use but for testing purpose.  
  
StandardGateway contains all the logic for module interconnection, discovering and messaging but rely on external plug-in for transport between gateways.  
Integrated with NeL, there is 2 gateway transports provided: a transport using NeL Layer 3 (with a server and client mode) and a transport using NeL Layer 5\.  
  
Note that almost all module operation can be done either programmatically or by using NeL commands. For example, you can create or delete modules, add or remove transport on gateway, plug or unplug module in sockets by using commands.  
  
There is also a security (or identification) system in the standard gateway.  
This system works with a security plug-in that can be added at run time on a gateway transport. This system allows the plug-in to add security tag element on a proxy description before it is disclosed by the gateway to all modules and other gateway. These security modules are then accessible from the IModuleProxy interface by any who want to check some identity or security info.