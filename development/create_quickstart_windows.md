---
title: Creating the Quick Start package for Windows
description: Steps for putting together the Quick Start package
published: true
date: 2026-11-12T12:00:00.000Z
tags: 
editor: markdown
dateCreated: 2021-06-15T16:07:30.581Z
---

These are the steps to create the Quick Start package from scratch. Only provided for reference.

Create a project folder. (We use **Y:\ryzomcore**)

Checkout repositories. Just copy **__prepare_checkout.bat** into the project folder, and run it from the terminal. If **graphics** takes too long, copy it from the previous package, and `git pull` to upgrade it.
ryzomcore -> ./**code**
ryzomcore_leveldesign -> ./**leveldesign**
ryzomcore_sound -> ./**sound**
ryzomcore_patchman -> ./**patchman**
ryzomcore_graphics -> ./**graphics**

<!--

Copy scripts from ./**code/tool/quick_start_win10** to the project folder, excluding LICENSE.

-->

Copy ./**pub/assets/interfaces** from previous package, the source bitmaps for these files are lost.

There is no ./**external** folder anymore. Python, MariaDB, nginx, PHP, phpMyAdmin, Perl, rrdtool, Dependencies and the command line utilities (ninja, jom, aria2c, nircmd, msxsl, 7za) come from the externals package, **C:\\2026q4_external_v143_x64**, which is updated separately (**Paths** in *tool/quick_start/config_default.json*, overridable in *.nel/config.json*). The quick start and the build pipeline run under its **python315**. The development web keeps its configuration, logs, phpMyAdmin copy and database under ./**pipeline/shard_dev**, and nothing is written into the externals folder.

Copy ./**pipeline/export** from the previous package to save A LOT OF TIME. It holds the 3ds Max exports of the graphics assets, which the package keeps: the gamedata build runs without 3ds Max. ~~If not, edit \_configure.bat to run the entire 1_export.py and 2_build.py processes, and restore the bat file at the end.~~

Start **Docker Desktop**, and run **code/tool/quick_start/configure_docker.py** with the package Python (**\_configure_docker.bat** does the same once the root is configured). It builds the Linux build images, the Steam Runtime images for the Linux clients, and the Wine image, and downloads the Visual Studio 2008 Wine prefix (with the 3ds Max 2010 SDK) and its 2026q4 v90 externals into the prefixes volume. The Windows 32-bit client and the 3ds Max 2010 plugins are built there. Only the 3ds Max 2010 plugins are built (**Toolchain/PluginMax/Versions**); the plugins for the later versions do not work at the moment.

While this is still copying, you may proceed with building (up to, but excluding, the \_\_prepare_wipe.bat step in this guide).

Copy **\_configure.bat** into the project folder.

Copy **config.json** into the ./**.nel** folder. Its **SignTool** section names the code signing certificate (the SHA1 thumbprint, the signtool of the Windows SDK, and an RFC 3161 timestamp server); the redist scripts and the client packages of the pipeline sign with it.

Run ./**\_configure.bat**, but **abort it <kbd>CTRL+C</kbd> once it starts creating directories** (it should not do this normally, it should exit with an error that the tools cannot be found).

<!--

Enter the build directory, and run **gcc_create.bat** and **vs_create.bat**.

-->

Then from the root directory, run **code_configure_rebuild_all.bat**, this will build all the executables. (This takes a long time, wait for this to complete.)

Enter the ./**redist** directory, run **all.bat**, this will arrange the tools and plugins for artist convenience.

Run the **\_\_prepare_wipe.bat** script, this removes leveldesign, shard, and sound data from the pipeline/export folder.

Copy ./**.nel/config.json** and **_configure.bat** back into the project folder, remove **\_\_prepare_wipe.bat**. Empty the **SignTool** **Sha1** in the copy of *config.json* that goes into the package.

<!--

~~Now you have all the tools ready, go back to the project folder, and run the edited **\_configure.bat** again, and go through the entire process. Then run the **\_\_prepare_wipe.bat** script again, and restore the *\_configure.bat* script.~~

-->

Create a zip file.
