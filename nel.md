---
title: NeL, the Nevrax Library
description: Game Engine
published: true
date: 2022-03-06T09:35:42.004Z
tags: 
editor: markdown
dateCreated: 2019-11-24T11:54:30.698Z
---

  The Nevrax Library (NeL) is an open source game engine. It was originally developed by Nevrax from 2000 to 2007, and historically targets OpenGL 1.x and Direct3D 9. Between 2007 and 2010, the project was carried on by the community, under the name OpenNeL. The project scope was expanded in 2010, with the publishing of the Ryzom source code, merging the OpenNeL project and the commercial Ryzom game into the Ryzom Core project. In 2014, Winch Gate introduced the Ryzom Forge project, refocusing on the commercial game. The Ryzom Core project is maintained independently by community.

# Libraries

* [NeL Misc](misc): General library handling system abstraction. Implements threading, file serialization, general utility classes specific to game development, and other common features.
* [NeL Net](net): Network messaging library for distributed services.
* [NeL Web](web): Web technologies utility library. HTTP, etc.
* [NeL 3D](3d): The 3D engine. Landscape, LOD, clusters, etc.
* [NeL Sound](sound): Sound engine. 3D sound positioning, portals and clusters, filters and reverb effects, etc.
* [NeL Georges](georges): Leveldesign sheet editing library.
* [NeL Ligo](ligo): Leveldesign landscape placement library.
* [NeL GUI](gui): In-game GUI system, with XML interface description and supporting texture atlas.

# Services

* [NeLNS](nelns): Network services.

# Plugins

* [NeL CEGUI](cegui): Allows using CEGUI as a GUI engine using the NeL 3D library.

# Drivers

* [Direct3D 9](direct3d9)
* [OpenGL 1.x](opengl1) *(Reference Implementation)*
* [OpenGL 3.x](opengl3)
* [DirectSound](dsound) *(Reference Implementation, Deprecated)*
* [OpenAL](openal)
* [FMod](fmod) *(Deprecated)*
* [XAudio2](xaudio2)

# Tools

...

# Samples

...

# Miscellaneous Developer Notes

* [Pipeline Service](pipeline_service) (Currently not applicable)
* [Pipeline Service Technical](pipeline_service_technical) (Currently not applicable)
* [Pipeline 3ds Max](pipeline_3dsmax) (Currently not applicable)
* [Pipeline 3D Export Tool Requirements](pipeline_3d_export_tool_requirements)
* [Pipeline Working Notes](pipeline_working_notes)
* [Repository History](repository_history)

---
---
---

## NeL Misc

Main library handling system abstraction. Implements threading, file serialization, and other common features.

### Responsibilities

* Vector Math Library
* Bitmap Loading and Saving
* Memory Allocators
* Logging
* Performance Timers
* File Serialization
* Threading, Coroutines, and Mutexes
* Resource Localization
* Hashing and Cryptography
* Compression
* Smart Pointers
* Unicode
* Commands, and Variables
* Configuration Files
* Debug Window
* HTTP

### Concerns

Thread classes are virtual for no reason.

Debug windows depend on GUI libraries directly. A standard interface and plugin mechanism would work better.

## NeL Net

Network functionality. Distributed mesh network.

## NeL 3D

3D rendering system.

* Materials (Shaders)
  * Standard
  * Multi texture
  * Lightmapped
  * Water
  * Reflection
* NURBS landscape
* Particle system
* Scene graph
* Mesh LOD

The 3D library is slightly dated. Materials are based on either fixed pipeline functionality, or specialized assembly shaders.

An experimental OpenGL 3.x driver has been implemented. However, the nature of the materials and meshes cause an excessive proliferation of shader variants to be generated. For future targets, we may need to investigate a restructuring of the shape material system.

NURBS landscape patches can only be created in 3ds Max, and painted with texture tiles and vertex colors using the NeL plugins for 3ds Max. The patches are modified to have a uniform texture tiling space. There does not seem to be any other common existing modeling packages which can deal with NURBS patches.

## NeL Ligo

The Ligo system is intended to split up a landscape in reusable blocks of 160m by 160m, of different area types, with sets of randomizable area borders.

It is currently missing editing tools within the NeL project. An attempt was made, as part of the OVQT project, but has not proven practical for use. A legacy tool, World Editor, exists as part of the Ryzom project, but conflates source graphical assets and built asset output. Ideally, the tool should function on source graphical assets only, as the landscape design is part of the graphics building process. Mission (NPC actor) editing should be a separate tool from landscape editing, since it concerns runtime data, rather than static built game data.

## NeL Georges

## NeL Sound

# Plugins

## NeL CEGUI

Bindings for NeL with the CEGUI library. Developed for Werewolf.

# Tools

# Samples