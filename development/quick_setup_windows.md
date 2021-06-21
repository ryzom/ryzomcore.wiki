---
title: Quick Setup for Windows
description: A preconfigured package to get a complete Ryzom Core development pipeline up and running on Windows
published: true
date: 2021-06-21T16:16:10.900Z
tags: 
editor: markdown
dateCreated: 2021-06-10T07:35:06.304Z
---

The **Ryzom Core Quick Start** package provides you with a fully preconfigured project folder. Enabling you to easily get started with running the entire asset creation and development pipeline to build your own MMORPG, and to collaborate on the Ryzom Core technologies.

This release integrates the complete game development workflow in one package. Build new assets. Add new landscape. Create new missions. Design a new sound library. Develop the client, shard, and web tools. Debug locally. Orchestrate production servers. Deploy client and server patches.

# Downloads

Download the following four archives, and extract as specified.
  
## Ryzom Core

* **Quick Start Package**: https://cdn.ryzom.dev/core/ryzomcore-quickstart-4.0-pre1.7z *(8.6 GiB)*
  * Extract to any directory. You will need about **250 GB** of free space. In this guide we'll use **Y:\ryzomcore**.
  
> Replace any occurence of **Y:\\ryzomcore** in this guide with your installation folder.
{.is-info}

## 3rd Party Libraries (Required)

### Precompiled using Visual Studio 2019
* **Source**: https://cdn.ryzom.dev/core/2019q4_external_v142_x64_src.7z *(151 MiB)*
  * Extract to **C:\\2019q4_external_v142_x64_src**
* **Qt Source**: https://cdn.ryzom.dev/core/qt-everywhere-src-5.13.1.tar.xz *(480 MiB)*
  * Extract to **C:\\2019q4_external_v142_x64_src\\qt-5.13.1**
* **Binaries and Debug Symbols**: https://cdn.ryzom.dev/core/2019q4_external_v142_x64.7z *(920 MiB)*
  * Extract to **C:\\2019q4_external_v142_x64**

# Requirements

* **Windows 10**: https://docs.microsoft.com/en-us/windows/apps/get-started/enable-your-device-for-development
* **Windows Terminal**: https://www.microsoft.com/en-us/p/windows-terminal/9n0dx20hk701 <!-- Remove in rev2 -->
* **Visual C++ Redistributable**: https://aka.ms/vs/16/release/vc_redist.x64.exe
* **Python 2.7**: https://www.python.org/downloads/release/python-2718/ <!-- Remove in rev2 -->
* **Git**: https://community.chocolatey.org/packages/git

# Optional

* For developing and debugging Windows executables (client and development shard):
  * **Visual Studio 2019**: https://visualstudio.microsoft.com/vs/
  * **Microsoft DirectX SDK (June 2010)**: https://www.microsoft.com/en-us/download/details.aspx?id=6812
* For building Linux executables and building the production shard:
  * **Ubuntu 18.04 LTS for WSL 1**: https://www.microsoft.com/en-us/p/ubuntu-1804-lts/9n9tngvndl3q
* For editing and rebuilding existing Ryzom graphics assets:
  * **3ds Max**: Version 9 or higher

# Configuration

## Initial Configuration

Ensure that you do not have any drive called **R:\\** in your system. This procedure will map the project drive to **R:\\**, due to certain tools which only support absolute paths, or which have hardcoded paths. 3ds Max project files should be opened through this mapped drive.

Run **\_configure.bat** from the **Y:\\ryzomcore** folder.

This script will ask for the Python 2.7 installation path <!-- Remove in rev2 -->, detect the project installation path, create some convenience shortcuts inside the installation folder, and run build pipeline setup script. If you ever move your installation to a different folder, just run this script again. Aside from the required 3rd party library archives above, the quick start package is fully self-contained.

![quick_configure_script.png](/development/quick_configure_script.png)

The pipeline setup script will ask for your 3ds Max installation and binary signing tool settings. These are optional. Set 3ds Max availability to 0 to disable 3ds Max in the pipeline. This is okay if you do not plan on modifying any existing assets, since prebuilt data is already included in the Quick Start package.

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

![web_on.png](/development/web_on.png)

Browse to **http://localhost:9042/setup/install.php?dev**. The default values should already be filled in correctly.

Ensure the SQL port is set to *9040*. The domain name should be *dev*, and the database *ring_dev*. The users directory should be *Y:/ryzomcore/pipeline/shard_dev/www*, using forward slashes, and no trailing slash. (Replace *Y:/ryzomcore* with your installation folder.)

Click on **Configure** to initialize the databases. The default user and password for the development setup is **admin**.

### phpMyAdmin

~~Browse to **http://localhost:9042/phpmyadmin/**, and log in with the default root user with no password.~~

~~There may be a warning on the bottom of the page, if so, click on **Find out why**, and then **Create** the phpMyAdmin database.~~

~~For convenience, click on the settings cog icon, disable *"Show databases navigation as tree"*, and **Apply**.~~

### Add domain and shard

Browse to **Y:\ryzomcore\external** and run the **web_config.bat** script.

You can verify the configuration by checking the **shard** table in the **nel** database using phpMyAdmin.

![web_shard_check.png](/development/web_shard_check.png)

There should be one shard. The value for **WsAddr** should match your local hostname.

### Create a player account

Browse to **http://localhost:9042/ams/?page=register**, and create your player account. You can make as many accounts as you need for testing.

To give your account developer privileges, go to the **user** table in the **nel** database. Enter **:DEV:** as new value for **Privilege** on the user.

# Play

## Launch a Development Shard

### Unifier

Run the **shard_unifier.bat** script. This launches the Unifier which joins the mainland an Ring shards together, as well as the administrative services. Wait for all the services to remove \*\*INIT\*\* from their title, then switch to the **SU** tab.

![run_shard_unifier.png](/development/run_shard_unifier.png)

### Mainland

To start the Mainland shard, run the **shard_mainland.bat** script. When all the tabs are opened, switch to the **EGS** tab. Wait for the services to finish \*\*INIT\*\*. EGS, GPMS, and IOS may take a while.

![run_shard_mainland.png](/development/run_shard_mainland.png)

> When the shard is ready, you may see `Executing query : [UPDATE shard SET shard_id = '901', WSOnline = '1', RequiredState = 'ds_open', MOTD = 'Shard up' WHERE shard_id = '901']` appearing in the *SU* log.
{.is-info}

### Ring

Run **shard_ring.bat**. This will start the Ring shard. Switch to the **DSS** tab.

![run_shard_ring.png](/development/run_shard_ring.png)

The development shard is stored under *Y:\ryzomcore\pipeline\shard_dev*. Its configuration files are generated from the *patchman* repository.

## Run the Client

Run the **client_dev.bat** script, log in. Create a character, and play or launch the Ring editor.

![ryzom_play.jpg](/development/ryzom_play.jpg)

> If you get an error *"no mainland shard available"*, execute the `rsm.setWSState 901 OPEN "Shard up!"` command in the SU tab. In case the error persists, stop and restart all the services.
{.is-info}

![ryzom_ring_editor.jpg](/development/ryzom_ring_editor.jpg)

# Next

> **TODO**: Link to next steps.
{.is-info}

* Recompile the client and server
* Add new creatures
* Add new equipment
* Add new landscape
* Populate the landscape
* [Set up a production shard](../production)

# Stopping the shard

Close the ring window. When that is finished, the mainland window. Then the unifier.

Run **web_off.bat**.
