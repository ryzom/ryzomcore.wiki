---
title: Quick Start for Windows
description: A preconfigured package to get a complete Ryzom Core development pipeline up and running on Windows
published: true
date: 2021-12-20T04:03:55.946Z
tags: 
editor: markdown
dateCreated: 2021-06-10T07:35:06.304Z
---

The **Ryzom Core Quick Start** package provides you with a fully preconfigured project folder. Enabling you to easily get started with running the entire asset creation and development pipeline to build your own MMORPG, and to collaborate on the Ryzom Core technologies.

This release integrates the complete game development workflow in one package. Build new assets. Add new landscape. Create new missions. Design a new sound library. Develop the client, shard, and web tools. Debug locally. Orchestrate production servers. Deploy client and server patches.

# Downloads

Download the following four archives, and extract as specified.
  
## Ryzom Core

* **Quick Start Package**: https://cdn.ryzom.dev/core/ryzomcore-quickstart-4.0-pre2.7z *(8.4 GiB)*
  * Extract to any directory. Make sure your folder path is very short, or you'll get path length errors. Don't put any spaces in the path. You will need about **250 GB** of free space. In this guide we'll use **Y:\ryzomcore**. Extract directly under your root folder, so your paths will be short like Y:\ryzomcore\code, for example.
  
> Replace any occurence of **Y:\\ryzomcore** in this guide with your installation folder.
{.is-info}

## 3rd Party Libraries (Required)

### Precompiled using Visual Studio 2019
* **Source**: [https://cdn.ryzom.dev/core/2019q4_external_v142_x64_src.7z](https://linkify.me/bl2cKga) *(151 MiB)*
  * Extract to **C:\\2019q4_external_v142_x64_src**
* **Qt Source**: https://cdn.ryzom.dev/core/qt-everywhere-src-5.13.1.tar.xz *(480 MiB)*
  * Extract to **C:\\2019q4_external_v142_x64_src\\qt-5.13.1**
* **Binaries and Debug Symbols**: https://cdn.ryzom.dev/core/2019q4_external_v142_x64.7z *(920 MiB)*
  * Extract to **C:\\2019q4_external_v142_x64**

# Requirements

* **Visual C++ Redistributable**: https://aka.ms/vs/16/release/vc_redist.x64.exe
* **Microsoft .NET Framework 2.0**: https://www.microsoft.com/en-ph/download/details.aspx?id=25150

# Optional

* For updating and contributing to the code and asset repositories:
  * **Git**: https://www.sourcetreeapp.com/ or https://community.chocolatey.org/packages/git
* For developing and debugging Windows executables (client and development shard):
  * **Visual Studio 2019**: https://visualstudio.microsoft.com/vs/
    * Workloads: **Desktop development with C++**
    * Individual components: **C++ MFC for latest v142 build tools (x86 & x64)**, **C++ ATL for latest v142 build tools (x86 & x64)**
  * **Microsoft DirectX SDK (June 2010)**: https://www.microsoft.com/en-us/download/details.aspx?id=6812
  * **CMake**: https://cmake.org/ or https://community.chocolatey.org/packages/cmake
* For building Linux executables and building the production shard:
  * **WSL 1** (not WSL 2): https://docs.microsoft.com/en-us/windows/wsl/install-win10
  * **Ubuntu 18.04 LTS for WSL 1**: https://www.microsoft.com/en-us/p/ubuntu-1804-lts/9n9tngvndl3q
* For editing and rebuilding existing Ryzom graphics assets:
  * **3ds Max**: Version 9 or higher

# Configuration

## Initial Configuration

Ensure that you do not have any drive called **R:\\** in your system. This procedure will map the project drive to *R:\\*, due to certain tools which only support absolute paths, or which have hardcoded paths. 3ds Max project files should be opened through this mapped drive.

Run **\_configure.bat** from the **Y:\\ryzomcore** folder.

This script will detect the project installation path, create some convenience shortcuts inside the installation folder, and run the build pipeline setup script. If you ever move your installation to a different folder, or want to change options, just run this script again. Aside from using the 3rd party libraries and tools listed above, as well as the *R:\\* drive, the quick start package is fully self-contained, and does not affect any system-wide settings.

![core4_configure.png](/development/core4_configure.png)

The pipeline setup script will ask for your 3ds Max installation and binary signing tool settings. These are optional.

Set 3ds Max availability to 0 to disable 3ds Max in the pipeline. This is okay if you do not plan on modifying any existing assets, since prebuilt data is already included in the Quick Start package.

Blank out the signing tool hash if you do not have a code signing certificate.

> You can get a code signing certificate from any reputable certificate shop. It is not necessary for development, but it is recommended when targeting production. The cheapest Sectigo certificate from [Xolphin](https://www.xolphin.com/signatures/code#1) is sufficient.
{.is-info}

> If you need to unmap the **R:\\** drive for other uses, run the **_r_uninit.bat** script. Run **_r_init.bat** anytime you want to work on the Ryzom Core project again. The **R:\\** drive is also unmapped upon reboot.
{.is-info}

The configuration may take a while. When it is done, press any key to close the configuration script.

## Install 3ds Max Plugins

If you have 3ds Max available, copy the appropriate build of 3ds Max plugins from **Y:\\ryzomcore\\distribution** directly into your 3ds Max installation folder.

## Configure Web

### NeL and Ryzom Core

Run the **web_on.bat** script. This will launch MariaDB at port 9040, PHP-CGI at port 9041, and Nginx on port 9042.

![core4_web_dash.png](/development/core4_web_dash.png)

Browse to **http://localhost:9042/setup/install.php?dev**. The default values should already be filled in correctly.

Click on **Configure** to initialize the databases. The default user and password for the development setup is **admin**.

You can verify the configuration by checking the **shard** table in the **nel** database using phpMyAdmin, which is located at **http://localhost:9042/phpmyadmin/**. Log into the local development database with the default **root** username and no password.

![web_shard_check.png](/development/web_shard_check.png)

There should be one shard. The value for **WsAddr** should match your local hostname.

### Create a player account

Browse to **http://localhost:9042/ams/?page=register**, and create your player account. You can make as many accounts as you need for testing.

To give your account developer privileges, go to the **user** table in the **nel** database. Enter **:DEV:** as new value for **Privilege** on the user.

# Play

## Launch a Development Shard

### Unifier

Run the **shard_unifier.bat** script. This launches the Unifier which joins the mainland and Ring shards together, as well as the administrative services. Wait for all the services to launch, then switch to the **SU** tab.

![core4_unifier_dash.png](/development/core4_unifier_dash.png)

### Mainland

To start the Mainland shard, run the **shard_mainland.bat** script. Wait for the services to launch. EGS, GPMS, and IOS may take a while during the first run. When all the tabs are opened, switch to the **EGS** tab.

If any service fails to start, use the controls in the dashboard to restart the service. This may occur due to port conflicts.

![core4_mainland_dash.png](/development/core4_mainland_dash.png)

### Ring

Run **shard_ring.bat**. This will start the Ring shard. Switch to the **DSS** tab.

![core4_ring_dash.png](/development/core4_ring_dash.png)

The development shard is stored under *Y:\ryzomcore\pipeline\shard_dev*. Its configuration files are generated from the *patchman* repository.

## Run the Client

Run the **client_dev.bat** script, log in. Create a character, and play or launch the Ring editor.

![ryzom_play.jpg](/development/ryzom_play.jpg)

![ryzom_ring_editor.jpg](/development/ryzom_ring_editor.jpg)

# Development

## Rebuild assets

Run **cmd_build_gamedata.bat** from the main project directory to open the build pipeline console.

To rebuild leveldesign, run the **leveldesign_dev.bat** convenience script.

The convenience scripts are self descriptive. Use the *build_gamedata* shortcut, and explore their contents in notepad to see how to issue commands to the build pipeline scripts directly.

* Insert link to build pipeline documentation here

## Recompile the client and server

The scripts to set up the build projects are located under /**build**.

To create all of the *Visual Studio 2019* projects for Windows builds, run the **vs_clean.bat** script to erase the existing folders, and then the **vs_create.bat** script. This will run CMake with the appropriate options.

For client development, open the *RyzomCore.sln* project under the *dev_x64* folder. The server development is under the *server_x64* folder.

In order to build Linux binaries, you'll need Ubuntu 18.04 LTS installed using WSL 1. Run the **gcc_apt_install.bat** script to install all requirements. Then run the **gcc_clean.bat** and **gcc_create.bat** script to prepare the build project folders.

From the main project directory, run /**gcc_vs_build.bat** to build all projects.

When targeting production, run **executables_dev.bat** from the build pipeline console to update executables in the installation files.

To update the artist tool folders, which are also used by the build pipeline, run **all.bat** from the /**distribution** directory.

## Reset the development shard

Make sure the shard, including the Web, is shut down.

From the /**external** folder, run the **web_wipe.bat** script.

Remove the **shard_dev** directory, located under /**pipeline**.

Open the build pipeline console, and run **python b3_shard_dev.py** to reinitialize the shard. Then follow the steps above again for reconfiguring the Web.

# Next

> **TODO**: Link to next steps.
{.is-info}

* Using the shard admin tool
* Updating translations
* Add new creatures
* Add new equipment
* Add a new Ring island
* Add a new continent
* Populate the landscape
* [Set up a production shard](../production)

# Stopping the shard

Close the Ring dashboard. When that is finished, the Mainland window. Then the Unifier. After that, close the Web.
