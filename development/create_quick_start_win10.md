---
title: Creating the Quick Start package for Windows
description: Steps for putting together the Quick Start package
published: true
date: 2021-06-15T16:13:48.755Z
tags: 
editor: markdown
dateCreated: 2021-06-15T16:07:30.581Z
---

# DRAFT

These are the steps to create the Quick Start package from scratch. Only provided for reference.

Create a project folder

Checkout repositories
ryzomcore -> code
ryzomcore_leveldesign -> leveldesign
ryzomcore_sound -> sound
ryzomcore_patchman -> patchman

Copy scripts from code/tools/quick_start_win10 to the project folder

Copy pub/assets/interfaces from previous package, the source bitmaps for these files are lost

Copy pipeline/export from the previous package to save A LOT OF TIME

run the \_\_prepare_wipe.bat script, this removes leveldesign data from the pipeline/export folder

Run \_configure.bat, but close it when it asks for build quality etcetera

Enter the build directory, and run gcc_create.bat and vs_create.bat

Then from the root directory, run gcc_vs_build.bat

