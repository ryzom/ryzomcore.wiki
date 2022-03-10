---
title: Changelog
description: 
published: true
date: 2022-03-10T20:36:54.357Z
tags: 
editor: markdown
dateCreated: 2020-03-27T06:00:37.793Z
---

# Release Schedule

Major versions include all changes that break file format compatibility or network compatibility. Minor versions include all fixes and features that do not require any data or network breaking changes.

The next major version is developed on the **develop** branch. The current major version is the **core4** branch.

Each major version has a separate set of testing shards running. The **nightly** branch tracks behind the develop branch for the development testing server.

A major version will be frozen and released approximately every year, if breaking changes were made, starting with version 4.0 in April 2022. Version 5.0 will be released around April 2022. Every three months for the latest major version, a minor version will be released. Along with each major version, a minor version for the previous major versions will be released too. In case there are no breaking changes, only a minor version will be tagged. Fixes may be applied to the last three major versions at most.

# Release Notes

## Development Branch

### 5.x

* ...

### 4.x

* ...

## Releases

### 4.0 (April 2022)

Branch: **core4**
Tag: **ryzomcore/v4.0**

* Multiple shards can now run on a single server.
  * Fixed shared memory conflict of Mirror Service.
  * Fixed filename conflict of client IOS string cache. *(\*)*
* Ryzom Ring is functional again, several bugs fixed on client and server side. *(\*)*
* Support HTTPS for the login webserver.
* User interface windows snap while being dragged.
* Right click to copy from ingame chat.
* Significant client performance improvements.
* Many bugfixes in asset build tools.
* Fixed several glitches in the D3D backend.
* Usage of ucstring is deprecated in favour of UTF-8 strings everywhere. *(\*)*
* Streaming NeL Packages for on-the-fly downloading of client assets.
* Hierarchical sound volume controllers are now enabled. *(\*)*
* Aligned CGameItem variables to cut server item inventory memory in half. *(\*)*
* Multiple font files can be used for one style, and specified per language.
* Many bugs fixed in the server code.
  * Fixed a bug in WS that caused occasional shard crashes.
  * Fixed missing log contexts for game items in EGS.
  * Fixed 64-bit support in AIS script.
* Quick Start package for Windows now available.

 *(\*)* Not fully merged into the **core4-atys** branch.
 
 ### NeL 0.7.0 (December 2009)

* New 3DSMAX Plugin: Tree Painter.
* New 3DSMAX Plugin: Advanced Patch Editing.
* New 3DSMAX Support: Installer available for 3DSMAX 2010.
* Linux Support: Expanded OpenGL support on Linux.
* Mac OSX Support: Added non-native OSX Support (requires X Windows).
* Added 64-bit platform support. (experimental)
* Added Qt-based Tools: Words Dictionary, Message Box, Tile Editor, NeLNS Launcher.
* Added XAudio2 Sound Driver.
* Completed OpenAL Sound Driver.
* Default build environment changed to CMake.
* Tons of bug fixes.
