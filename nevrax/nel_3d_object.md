---
title: How to build 3D nel object
description: 
published: true
date: 2022-03-06T07:50:50.059Z
tags: 
editor: markdown
dateCreated: 2022-03-06T07:50:50.059Z
---

This web page have been made by the communauty of Nevrax. This is an exaustive documentation which have to be improved by communauty in order to allow people to access all the power of Nel engine.

I swear this help people to make their first step with 3D modeling for Nevrax , and people will bring and share their knowledge with all the communauty.

# Introduction

Nevrax doesn't have build his own editor and at the moment there is no easy and fast way like Quake editor to build a map and directly import it into client.

Nevrax has choosed to take advantage of the powerfull 3DSMAX usually use for 3D game modeling.

The disadvantage, Nevrax doesn't import 3dsmax files ( .max or .dxf ). So there is a set of tools wich has to be used to make 3dsmax objects ( mesh , animation , particule system, .. ) importable by a Nel client like snowball.

I propose to explain the way to how to build 3D nel object.

# How to ...

First we have to configure some tools ( not all for the moment ).

## How to build, install and configure tools

This documentation **we suppose you have build snowball** and it s running because you need to be able to build snowball to continue here.

Almost tools are distribuated under source format so there are **no tools binaries available at the moment** and you will have to build all of them.

Tools not given by Nevrax:
-   You need to **install 3DSMAX 3 and character studio 3.**
-   You need to **download and install CYGWIN**( Unix terminal émulation for windows )**.**

Nevrax's Tools are in /code/nel/tools directorie and in his subdirectories and there are 3 kind of tools.

### Plugins and tools for 3DSMAX.

Plugins and tools have to be compiled as all others tools. Compilation ol tools is well documented and i recommand you to read this documents.

-   **/code/nel/tools/3D/plugin_max/compilation_notes.txt**
-   **/code/nel/tools/3D/plugin_max/compilation_notes_vc7.txt**

You can find documentation about how to paint zone under 3D studio.zone.

#### How to paint zone under 3D studio.

Waiting for documentation.

### Tools use for convert 3DSMAX data to be used by Nel client.

> **document missing**
{.is-danger}

### Others tools like Object viewer, Tile edit, Zviewer,...

> **document missing**
{.is-danger}
