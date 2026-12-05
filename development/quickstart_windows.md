---
title: Quick Start for Windows
description: A preconfigured package to get a complete Ryzom Core development pipeline up and running on Windows
published: true
date: 2026-11-12T12:00:00.000Z
tags: 
editor: markdown
dateCreated: 2021-06-10T07:35:06.304Z
---

The **Ryzom Core Quick Start** package provides you with a fully preconfigured project folder. Enabling you to easily get started with running the entire asset creation and development pipeline to build your own MMORPG, and to collaborate on the Ryzom Core technologies.

This release integrates the complete game development workflow in one package. Build new assets. Add new landscape. Create new missions. Design a new sound library. Develop the client, shard, and web tools. Debug locally. Orchestrate production servers. Deploy client and server patches.

# Downloads

Download the following three archives, and extract as specified.
  
## Ryzom Core

* **Quick Start Package**: https://cdn.ryzom.dev/core/ryzomcore-quickstart-4.0-pre3.7z *(8.49 GiB)*
  * Extract to any directory. Make sure your folder path is very short, or you'll get path length errors. Don't put any spaces in the path. You will need about **250 GB** of free space. In this guide we'll use **Y:\ryzomcore**. Extract directly under your root folder, so your paths will be short like Y:\ryzomcore\code, for example.
  
> Replace any occurence of **Y:\\ryzomcore** in this guide with your installation folder.
{.is-info}

## 3rd Party Libraries (Required)

<!-- Synchronize with https://wiki.ryzom.dev/e/en/nel/compile_windows -->

### Precompiled using Visual Studio 2022
* **Source**: *(Optional)* https://cdn.ryzom.dev/core/2026q4_external_v143_x64_src.7z *(3.71 GiB)*
  * Extract to **C:\\2026q4_external_v143_x64_src**
* **Binaries and Debug Symbols**: https://cdn.ryzom.dev/core/2026q4_external_v143_x64.7z *(2.03 GiB)*
  * Extract to **C:\\2026q4_external_v143_x64**

# Requirements

* **Visual C++ 2022 Redistributable**: https://aka.ms/vs/17/release/vc_redist.x64.exe
* **Microsoft .NET Framework 2.0**: https://www.microsoft.com/en-ph/download/details.aspx?id=25150

## Optional

<!-- Synchronize partially with https://wiki.ryzom.dev/e/en/nel/compile_windows -->

* For updating and contributing to the code and asset repositories:
  * **Git**: https://www.sourcetreeapp.com/ or https://community.chocolatey.org/packages/git
* For developing and debugging Windows executables (client and development shard):
  * **Visual Studio 2022**: https://visualstudio.microsoft.com/vs/
    * Workloads: **Desktop development with C++**
    * Individual components:
      * **Windows 11 SDK (latest)**
      * **C++ MFC for latest v143 build tools (x86 & x64)**
      * **C++ ATL for latest v143 build tools (x86 & x64)**
  * **Microsoft DirectX SDK (June 2010)**: https://www.microsoft.com/en-us/download/details.aspx?id=6812
  * **CMake**: https://cmake.org/ or https://community.chocolatey.org/packages/cmake
* For building Linux executables and building the production shard:
  * **WSL**: https://docs.microsoft.com/en-us/windows/wsl/install-win10
  * **Docker for Windows**: https://docs.docker.com/desktop/windows/install/
* For editing and rebuilding existing Ryzom graphics assets:
  * **3ds Max**: Version 9 or higher

# Configuration

## Install 3ds Max Plugins

If you have 3ds Max available, copy the appropriate build of 3ds Max plugins from Y:\\ryzomcore\\**redist** directly into your 3ds Max installation folder.

## Initial Configuration

Ensure that you do not have any drive called **R:\\** in your system. This procedure will map the project drive to *R:\\*, due to certain tools which only support absolute paths, or which have hardcoded paths. 3ds Max project files should always be opened through this mapped drive.

Optionally, edit Y:\\ryzomcore\\**.nel\\config.json** before proceeding. Configure the paths to your 3ds Max installation, as well as the fingerprint for your code signing certificate. Leave as-is if not applicable.

Run **\_configure.bat** from the **Y:\\ryzomcore** folder.

This script will detect the project installation path, create some convenience shortcuts inside the installation folder, and run the build pipeline setup script. If you ever move your installation to a different folder, or want to change options, just run this script again. Aside from using the 3rd party libraries and tools listed above, as well as the *R:\\* drive, the quick start package is fully self-contained, and does not affect any system-wide settings.

![core4_configure_pre3.png](/development/core4_configure_pre3.png)

> You can get a code signing certificate from any reputable certificate shop. It is not necessary for development, but it is highly recommended when targeting production. The cheapest Sectigo certificate from [Xolphin](https://www.xolphin.com/signatures/code#1) is sufficient.
{.is-info}

> If you need to unmap the **R:\\** drive for other uses, run the **_r_uninit.bat** script. Run **_r_init.bat** anytime you want to work on the Ryzom Core project again. The **R:\\** drive is also unmapped upon reboot.
{.is-info}

The first-time configuration may take a while. When it is done, press any key to close the configuration script.

## Configure Web

### NeL and Ryzom Core

Run the **web_on.bat** script. This will launch MariaDB at port 9040, PHP-CGI at port 9041, and Nginx on port 9042.

![core4_web_dash.png](/development/core4_web_dash.png)

Browse to **http://localhost:9042/setup/install.php?dev**. The paths, ports and database names should already be filled in correctly.

Choose a **Setup Password** and an **Admin Password** of at least 8 characters each. Then fill in the **Administrator Account** panel with a login, an e-mail address and a password. This is your first game account, and it gets the **:DEV:** privilege.

Click on **Configure** to initialize the databases. The user for the shard admin tool at **http://localhost:9042/admin/** is **admin**, with the Admin Password you chose.

You can verify the configuration by checking the **shard** table in the **nel** database using phpMyAdmin, which is located at **http://localhost:9042/phpmyadmin/**. Log into the local development database with the default **root** username and no password. MariaDB only listens on localhost, and the **/phpmyadmin/**, **/admin/** and **/setup/** pages are only served to browsers on this machine.

![web_shard_check.png](/development/web_shard_check.png)

There should be one shard. The value for **WsAddr** should match your local hostname.

### Create a player account

The administrator account you entered in the installer is ready to play with. It also signs in to the account tool at **http://localhost:9042/account/**, which the **localhost_account** shortcut in your installation folder opens.

Registration is closed by default. To make more accounts for testing, sign in to the account tool with the administrator account, go to the **Dev** page, set **Account Registration** to **1**, and save the settings. Then browse to **http://localhost:9042/account/?page=register**, and create as many accounts as you need.

To give another account developer privileges, go to the **user** table in the **nel** database. Enter **:DEV:** as new value for **Privilege** on the user.

> A quick start that was configured with the **4.0** package (Python 2.7 and the web servers in its own **external** folder) runs everything from the **C:\\2026q4_external_v143_x64** package after the upgrade: Python 3, MariaDB, PHP, nginx and phpMyAdmin. The **external** folder of the project is not used anymore, and **\_configure.bat** writes the configuration of the development web into **pipeline\\shard_dev\\web**. The database keeps its place in **pipeline\\shard_dev\\mysql**: after the first **web_on.bat** with the newer MariaDB, run `"%RC_MARIADB_DIR%\bin\mysql_upgrade" -u root --port=9040` from **cmd_tools.bat** once, then the setup upgrade below. The setup upgrade also points the development domain at its services on **127.0.0.1**, where the development shard listens.
{.is-info}

> A quick start that was configured before the account tool replaced the AMS, the old account management system, needs the setup upgrade once after updating the code: browse to **http://localhost:9042/setup/upgrade.php**, which asks for your setup password. The accounts you have are kept. Run **\_configure.bat** again for the **localhost_account** shortcut, and delete the **localhost_ams** shortcut, which leads nowhere now. The [upgrade notes](https://github.com/ryzom/ryzomcore/blob/core4/web/README.md) of the web services have the details.
{.is-info}

# Play

## Launch a Development Shard

The shard scripts open the [service dashboard](/development/servdash): servdash_gui in its own window, or, with `"Headless": true` in **.nel\config.json**, servdash_cli in the console for a box reached over SSH. Each process has a row with a state light and a start or stop button, and the pane of the selected process shows its console with a command line. The screenshots below are of the older Win32 dashboard; the layout is the same.

The development domain binds every service port to localhost (`BindAddress = "127.0.0.1";` in **patchman\shard_ctrl_dev.txt** and in the AES config), so the naming services, the service ports, the admin ports and the backup service cannot be reached from other machines. The client ports of the FES (UDP and QUIC, 47911 and 47912), the client ports of the session browser (TCP, the FES port plus 1000: 48911 and 48912, used by the Ring terminals, the character selection and moves between shards) and the web server on port 9042 are the only ports open to the network, and the web server refuses the database console, the web admin and the installer to other machines.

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

If you want to update all repositories before proceeding, first run Y:\\ryzomcore\\**\_upgrade.bat**

Run **\_configure_docker.bat**. This will prepare the necessary Docker build images. This step is only required to build production server and client binaries for Linux.

To configure and build all projects, run **code_configure_rebuild_all.bat**. This may take a while.

The Visual Studio project for client development can be found under Y:\\ryzomcore4\\**build_win32\\client_dev\\RyzomCore.sln**. By default it uses .\\**pipeline\\client_dev** as working directory to connect to your local development shard.

When rebuilding for production, run the **executable_dev.bat** script from the gamedata build terminal to update the client and server installation layouts with the newly built binaries.

## Run the tools

The NeL and Ryzom Core tools are built with the rest by **code_configure_rebuild_all.bat** (later builds: **code_build_game_dev.bat**), into Y:\\ryzomcore\\**build_win32\\tools\\bin\\Release** (and **Debug**). The tools that use Qt are built with one Qt: the first of the list of the configuration (**qt6**, then **qt5**, then **qt4**) that the 3rd party libraries have, Qt 6.12 with the **2026q4** package and Qt 5.15 with a package that has no Qt 6. Built with Qt 6, the tools need Windows 10 or later. The development client and server are built with the static Qt 6 (the list **GameQt** of the configuration: **qt6_static**, then **qt5_static**), so their configuration tool and crash report need no Qt libraries beside them.

When a project that was set up with other 3rd party libraries, or before the tools moved to Qt 6, is configured again (**_configure.bat**, **_upgrade.bat**), the tools build that was made with another Qt is emptied and configured anew, and the next build rebuilds it. The configure step says so when it does; the other builds are left as they are. Close the tools before you run it.

Run **cmd_tools.bat** from the main project directory to open the tools terminal. Its path has the tools build, the 3rd party libraries and their Qt, and it sets **QT_PLUGIN_PATH** to the plugins of that Qt, so the tools start where they are built, by their name: nothing needs to be copied or configured. **cmd_tools_debug.bat** does the same with the Debug build.

To edit the NeL materials of the models in the graphics folder, type `nl_material_editor` in the tools terminal. The **NeL Material Editor** opens without a scene: open a `.max` file or another model with **File > Open**, which starts in the graphics folder of the project, as the tools terminal is in the project. It finds the project from the file it opens, by going up to the nearest folder that holds **.nel**, so it works the same below **R:\\**, and a file of another project switches it to that project. How to use it is on [NeL Material Editor](/graphics/material_editor).

* Give it a file to open, as a path from where you are or as **R:\\graphics\\...**.
* `--root <folder>` or `--graphics <folder>` states the project for the whole run, for a layout without **.nel**.
* **View > Driver** chooses OpenGL, OpenGL 3 or Direct3D.
* `nl_material_editor --ctrl-listen` makes the editor available to the nel_mcp of the quick start, for an agent: see [Material Editor Control Endpoint](material_editor_control).

To check the tools build and its terminal, run `"%RC_PYTHON3_DIR%\python" "%RC_CODE_DIR%\tool\quick_start\check_tools.py"` from the tools terminal, and again with `--debug` for the Debug build and **cmd_tools_debug.bat**. It checks that the tools are configured with one Qt, the one the configuration chooses, and build the NeL Material Editor with it, and that the terminal finds every module the Qt tools load (the libraries of that Qt and its plugins, the NeL drivers of the editor), without starting them. A program or a plugin folder of another Qt is reported.

For artists, **redist\\nel_tools_win_x64.bat** (which **redist\\all.bat** runs) puts the tools, the NeL Material Editor among them with the export tools it runs for **File > Export Scene** and **Save As glTF**, with the runtime of the Qt they are built with and their drivers into **redist\\nel_tools_win_x64**. It stops with an error, and leaves the previous package as it was, when the tools were built with another Qt than the configuration now chooses.

## Reset the development shard

Make sure the shard, including the Web, is shut down.

Run the **web_wipe.bat** script from the main project directory. It removes the database, the web configuration of the project under .\\**pipeline\\shard_dev\\web**, and the configuration the web setup wrote into the code folder.

Remove the **shard_dev** directory, located under .\\**pipeline**.

Run **\_configure.bat** again. It writes the web configuration, and reinitializes the shard.

**Then follow the initial configuration steps again for reconfiguring the Web.**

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

Close the Ring dashboard. When that is finished, the Mainland window. Then the Unifier. After that, close the Web. In the console, **F12** twice does the same for one dashboard, and `servdash_cli --shutdown-all` stops every running dashboard with its services.
