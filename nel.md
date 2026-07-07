---
title: NeL, the Nevrax Library
description: Game Engine
published: true
date: 2023-03-26T20:24:50.860Z
tags: 
editor: markdown
dateCreated: 2019-11-24T11:54:30.698Z
---

The Nevrax Library (NeL) is an open source game engine. It was originally developed by Nevrax from 2000 to 2007, and historically targets OpenGL 1.x and Direct3D 9. Between 2007 and 2010, the project was carried on by the community, under the name OpenNeL. The project scope was expanded in 2010, with the publishing of the Ryzom source code, merging the OpenNeL project and the commercial Ryzom game into the Ryzom Core project. In 2014, Winch Gate introduced the Ryzom Forge project, refocusing on the commercial game. The Ryzom Core project is maintained independently by community.

# Getting Started

* Compile NeL [using Visual Studio on Windows](compile_windows) or [using GCC on Linux](compile_linux)
* [Set up a new personal project](new_project) and [write a main game loop](main_game_loop) to [create a Hello World sample application](hello_world)
* Continue with the [complete list of NeL tutorials](tutorials) covering 3D rendering, textures, shapes, lighting, animation, and particle systems
* [Play the Snowballs demo game](snowballs)
  
# Documentation

## Libraries

* [NeL Misc](misc): General library handling system abstraction. Implements threading, file serialization, general utility classes specific to game development, and other common features.
* [NeL Net](net): Network messaging library for distributed services.
* [NeL Web](web): HTTP client, SSL certificates, and streamed package downloading.
* [NeL 3D](3d): The 3D engine. Landscape, LOD, clusters, etc.
* [NeL GUI](gui): In-game GUI system, with XML interface description and supporting texture atlas.
* [NeL PACS](pacs): Graph-based 2.5D collision detection library.
* [NeL Sound](sound): Sound engine. 3D sound positioning, portals and clusters, filters and reverb effects, etc.
* [NeL Georges](georges): Leveldesign data sheet editing library.
* [NeL Ligo](ligo): Leveldesign landscape placement library.

## Services

* [NeL NS](ns): Network services.

## Plugins

* [NeL CEGUI](cegui): Allows using CEGUI as a GUI engine using the NeL 3D library.

# Contributing

* [Coding conventions](coding_conventions): Coding conventions and style guide to be followed for the NeL and Ryzom Core projects.
* [How to submit a patch](submit_patch): How to submit a patch by preparing a Pull Request on GitHub.

# Development Philosophy

We believe that any cutting edge interactive entertainment product needs a technology platform that is tuned to its specific requirements. NeL is intended to be considered as a library of components that can be added to, adapted or extended to meet the specific requirements of the products that are based on it.

It is not a complete out-of-the-box solution for absolutely any game that can be imagined. However, it is clear that "look-alike" products that use the complete set or a sub-set of the features from an existing NeL product (such as Ryzom) may get away with no extra technology development work at all.

Any technology developed for new NeL-based products should be fed back into NeL to allow the library to evolve and to stay at the leading edge.

The NeL developers work closely with product development teams to ensure that the solutions provided by NeL are perfectly adapted to the requirements of their product. In the case of Ryzom, for example, the product contains animated characters walking around and interacting with each other in indoor and outdoor environments.

### What's included with the NeL engine

* 3D engine
* Sound engine
* Network engine
* Collision engine
* Tools
* Documentation *(this Wiki)*

### What might a game developer need to implement

* AI systems
* Game rules services
* Player management services
* Billing systems
* Game master and customer support tools
* Client application
* Audio-visual assets, level design, AI and other such game data
* Client/Server communication solution
* Localization systems (as required)
* Patching system to update the client
* Systems for determining which player should receive what information
* Backup system to store persistent information
* Systems for distributing data across the shard services (as required)

# Developer Notes

* [Code Compatibility Target](code_compatibility_target)
* [Windows Compatibility Targets](windows_compatibility_targets)
* [3ds Max Plugin Compatibility](plugin_max_compatibility)
* [Visual C++ 2008 build environment on Linux using Wine](vs2008_linux_wine)
* [Building ryzomcore's 3ds Max plugin (PluginMax) under Wine](vs2008_wine_pluginmax_build)
* [Bumping the NeL version](version_bump)

# See Also

* [Games using NeL](games)
* [Repository History](repository_history)
