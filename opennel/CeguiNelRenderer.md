---
title: Using the CEGUI Renderer Plugin
description: 
published: true
date: 2022-03-10T11:20:35.754Z
tags: 
editor: markdown
dateCreated: 2022-03-10T11:02:00.689Z
---

> This piece of documentation is quite old. Please help review it! The plugin was last tested with CEGUI 0.5.0.
{.is-warning}


## Introduction

What is NeLRenderer?

## Getting NeLRenderer

You can download it from Ironic Entertainment

## Using NeLRenderer

Here is how you include it in your program. Skinning and more information can be found at the [CEGUI Wiki![](https://web.archive.org/web/20080905203144im_/http://www.opennel.org/confluence/images/icons/linkext7.gif)](https://web.archive.org/web/20080905203144/http://www.cegui.org.uk/wiki/index.php/Main_Page) website.

## Helping Out

If you have experienced a problem related to NeL renderer or want to help fix or add features in NeLRenderer please report them at the [JIRA site![](https://web.archive.org/web/20080905203144im_/http://www.opennel.org/confluence/images/icons/linkext7.gif)](https://web.archive.org/web/20080905203144/http://dev.ironicentertainment.org/jira/browse/CEN) for the renderer.

---

*From https://web.archive.org/web/20070216210720/http://ironicentertainment.com/cegui/index.html*

**Summary**

Ironic Entertainment is pleased to present this technical demo which brings together the excellent 3D windowing and widget toolkit [CEGUI](https://web.archive.org/web/20070216210720/http://crayzedsgui.sourceforge.net/) with the powerful MORG framework [NeL](https://web.archive.org/web/20070216210720/http://www.nevrax.org/). The result: a robust windowing/widget toolkit solution that fills a sizable gap in the NeL framework and allows developers access to future CEGUI improvements as well as CEGUI toolset enhancements.

CEGUI is an open source, cross platform, 3D engine neutral, object oriented 3D widget toolkit written in C++. NeL is an open source, cross platform, robust framework for creating MORGs.

**Purpose**

Creating a MORG is an extremely daunting and complex task. Even when using NeL to jump start the development process, design and development challenges are abundant. One of these challenges is that there is no 3D GUI toolkit included for NeL clients to use. There is little to be gained by a developer writing yet another GUI toolkit and this expends valuable development time. Integrating CEGUI and NeL allows game developers to focus on the work at hand: creating the game of their dreams.

**Screenshots**

Everyone enjoys eye candy... Please note that the screenshots below have v-sync enabled (i.e. fps are limited by the monitor's refresh rate).


[![screenshot000.jpg](/nel/cegui/thumb/screenshot000.jpg)](/nel/cegui/screenshot000.jpg) [![screenshot001.jpg](/nel/cegui/thumb/screenshot001.jpg)](/nel/cegui/screenshot001.jpg) [![screenshot002.jpg](/nel/cegui/thumb/screenshot002.jpg)](/nel/cegui/screenshot002.jpg) [![Demo Controls with Transparency](/nel/cegui/thumb/screenshot003.jpg)](/nel/cegui/screenshot003.jpg) [![Editing Text](/nel/cegui/thumb/screenshot004.jpg)](/nel/cegui/screenshot004.jpg) [![Windows with Demo Controls](/nel/cegui/thumb/screenshot005.jpg)](/nel/cegui/screenshot005.jpg)

**Usage**

To use the binaries, download one and extract it, preserving paths. Then download the datafiles and extract them into that directory, again preserving paths.

Esc - Quits immediately.

F2 - Generates a screenshot.

F3 - Outputs performance statistics to the log.

**Details**

Included on this page is our release of the driver, a demo for that driver, and the source for the demo. Our NeL Renderer for CEGUI is licensed under the terms of the [GPL](https://web.archive.org/web/20070216210720/http://www.gnu.org/copyleft/gpl.html), which is the same license that NeL uses.

Ironic Entertainment has written a driver which uses NeL as its rendering layer. Release mode of both the demo and the driver are, in NeL terms, "ReleaseDebug." The frame-rate locks at the speed of your monitor's refresh rate. Despite the fact the windows are titled "Demo 7" this is a full reimplementation of the actual Demo 7 release. Please note that this is only a Tech Demo, rather a proof concept application to show the feasibility of integrating NeL and CEGUI. Code quality is not of production quality but is sufficient to prove that the concept is a workable solution.

A simple input driver has been added to the renderer. If you wish you may just disable this input driver by using the deactivate()/deactivateInput() methods.

Thanks for your interest in the NeL CEGUI Technical Demo!

**Downloads**

Please send bug reports, comments, suggestions and enhancements to Matt Raykowski at the email address provided below.

_Binaries:_

[NeL CEGUI win32 Demo v1.0 (Debug Mode)](https://web.archive.org/web/20070216210720/http://ironicentertainment.com/cegui/nel-cegui-demo-bin-win32-debugmode_v1.0.zip)

[NeL CEGUI win32 Demo v1.0 (Release Debug Mode)](https://web.archive.org/web/20070216210720/http://ironicentertainment.com/cegui/nel-cegui-demo-bin-win32-releasedebugmode_v1.0.zip)

[NeL CEGUI Demo Datafiles v1.0](https://web.archive.org/web/20070216210720/http://ironicentertainment.com/cegui/nel-cegui-datafiles_v1.0.zip)

_Source Code:_

[NeL CEGUI Demo Source v1.0](https://web.archive.org/web/20070216210720/http://ironicentertainment.com/cegui/nel-cegui-demo-src_v1.0.zip)

[NeL CEGUI Driver Source v1.0](https://web.archive.org/web/20070216210720/http://ironicentertainment.com/cegui/nel-cegui-driver-src_v1.0.zip)

**Authors**

_Remove NOSPAMPLEASE from the email address_

Matthew Raykowski (sfb) <Matt.Raykowski {AT} ironicentertainmentNOSPAMPLEASE.com\>

Henri Kuuste (RTSan) <Henri.Kuuste {AT} ironicentertainmentNOSPAMPLEASE.com\>