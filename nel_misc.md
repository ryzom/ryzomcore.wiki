---
title: NeL Misc
description: 
published: true
date: 2019-11-24T12:06:23.103Z
tags: 
---

# Responsibilities

* Vector Math Library
* Bitmap Loading and Saving
* Memory Allocators
* Logging
* Performance Timers
* File Serialization
* Threading, Coroutines, and Mutexes
* Resource Localization
* Hashing
* Smart Pointers
* Unicode
* Commands, and Variables
* Configuration Files
* Debug Window

# Concerns

Thread classes are virtual for no reason.

Debug windows depend on GUI libraries directly. A standard interface and plugin mechanism would work better.