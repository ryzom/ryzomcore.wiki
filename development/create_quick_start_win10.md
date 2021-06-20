---
title: Creating the Quick Start package for Windows
description: Steps for putting together the Quick Start package
published: true
date: 2021-06-20T02:37:12.514Z
tags: 
editor: markdown
dateCreated: 2021-06-15T16:07:30.581Z
---

# DRAFT

These are the steps to create the Quick Start package from scratch. Only provided for reference.

Create a project folder

Checkout repositories
ryzomcore -> /code
ryzomcore_leveldesign -> /leveldesign
ryzomcore_sound -> /sound
ryzomcore_patchman -> /patchman
ryzomcore_graphics -> /graphics

Copy scripts from /**code/tools/quick_start_win10** to the project folder

Copy /**pub/assets/interfaces** from previous package, the source bitmaps for these files are lost

Copy /**pipeline/export** from the previous package to save A LOT OF TIME (if not, edit \_configure.bat to run the entire 1_export.py and 2_build.py processes, and restore the bat file at the end)

While this is still copying, you may proceed with building (up to but excluding the \_\_prepare_wipe.bat step).

Run **\_configure.bat**, but **close it when it asks for build quality** etcetera

Enter the build directory, and run **gcc_create.bat** and **vs_create.bat**

Then from the root directory, run **gcc_vs_build.bat**, this will build all the executables (this takes a long time, wait for this to complete)

Copy /**distribution/utils** from a previous package, these are 3rd party tools, look for updated exe if you want

Enter the distribution directory, run **all.bat**, this will arrange the tools and plugins for artist convenience, and also for the build pipeline

In the **/external** folder, extract the latest **conemu**, **mariadb**, **nginx**, **php**, and **phpmyadmin** <!-- Remove conemu, add python27 and rrdtool in rev2 --> (see [./web_windows](./web_windows))

Run the **\_\_prepare_wipe.bat** script, this removes leveldesign, shard, and sound data from the pipeline/export folder

Create a zip file, excluding the **\_\_prepare_*.bat** scripts.

~~Now you have all the tools ready, go back to the project folder, and run **\_configure.bat** again, and go through the entire process.~~