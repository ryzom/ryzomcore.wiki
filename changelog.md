---
title: Changelog
description: 
published: true
date: 2021-06-15T19:15:58.477Z
tags: 
editor: markdown
dateCreated: 2020-03-27T06:00:37.793Z
---

# Changelog

## Development Branch

### 5.x

* ...

### 4.x

* ...

## Releases

### 4.0 (June 2021)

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
* Multiple font files can be used for one style, and specified per language.
* Many bugs fixed in the server code.
  * Fixed a bug in WS that caused occasional shard crashes.
  * Fixed missing log contexts for game items in EGS.
  * Fixed 64-bit support in AIS script.
* Quick Start package for Windows now available.

 *(\*)* Not fully merged into the **core4-atys** branch.