---
title: NeL Misc
description: 
published: true
date: 2022-03-07T11:33:10.734Z
tags: 
editor: markdown
dateCreated: 2019-11-26T05:42:01.653Z
---

The NeL Misc library contains all the core types and functionality and utilities necessary to use the Net, 3D or PACS libraries.

It also includes a handful of handy utilities that don't belong in any of the other libraries.

# Console, Configuration, and Debugging
* [Handling Command Line Options](cmd_args) *(TODO)*
* [Using Logging](log): Debugging macros (assertions, debugging information, warnings,...) w/ link to displayers
* [Console Commands](console_command): This system is handy for managing a command line at run time.
* [Console Variables](console_variable)
* [Basic Debugging](debug_basics)
* [Custom Logging](log_custom): Displayer system which abstracts the displayer (may be stdout, a file, a console window, etc.)
* A log message management system based on displayers. Provides message filtering functionality and support for multiple simultaneous displayers.
* [Using Config Files](config): A configuration file loading and management system capable of detecting changes to configuration

# Unicode and Internationalization
* [String Utilities](string): Unicode string management
* [Internationalization](i18n): System for management of internationaly localised text

# File Serialization and Path Management
* [Serialization](serial)
* [File and Path Management](file_path): A Search path management system for locating data files
* [Creating and Using Big Files](bnp)
* [Creating and Using XML Packs](xml_pack)
* [Class Registry](class_registry): The Class registry which allows instantiation of polymorphic classes by name.

# Cross-platform Portability
* Base data types, platform independent data type definitions such as sint32, uint32, etc., and exception base classes
* [Events and Managing Input](events_input): Generalised event management system (c/f windows) used for input (keyboard, mouse, etc)
* System information retrieval (retrieves info on the system OS, processor, RAM)
* [Time Tools](timer): OS independent time retrieval (retrieves time from local machine's clock)
* [Threading](threading): OS independent thread & mutex management with Posix and Windows implementations
* [Library Loading](dynamic_libraries)
* [Application Contexts](app_context)

# Maths
* Quaternion classes for quaternion maths
* Matrix classes for 3D maths
* 2D and 3D vector classes in integer, single precision and double precision float implementations
* Plane class with associated functionality - projection of vector onto plane, polygon or line segment clipping against plane, etc.
* Bounding box and bounding sphere implementations with 1001 associated utility routines

# Memory management
* Reference counting system with smart pointers
* Block and pool based memory managers for minimisation of memory fragmentation
* A Fifo manager that houses arbitrary non-uniform sized data blocks. The fifo size is dynamic but memory allocation and liberation is minimal.

# Bitmap Utilities
* Complete implementation of different formats of RGBA colour representations
* Functionality for loading and treating bitmaps of different formats

# Utilities
* A system for queuing tasks for threads to process. This system is handy for things like background loading.
* Complete implementation of arbitrary sized bit arrays

# Sources
* https://web.archive.org/web/20070418012757/http://www.nevrax.org/tikiwiki/tiki-index.php?page=NeLMisc
* https://web.archive.org/web/20100511090441/http://www.opennel.org/confluence/display/~mattr/MtrNelManualNotes
