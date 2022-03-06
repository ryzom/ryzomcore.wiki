---
title: Repository History
description: 
published: true
date: 2022-03-06T04:19:23.403Z
tags: 
editor: markdown
dateCreated: 2022-03-06T04:11:09.200Z
---


The original NeL CVS was a subset of the Ryzom CVS used at Nevrax. This subset forked to OpenNeL. A subset of the full repository was brought in when the project renamed to Ryzom Core. A private fork for the server was kept by Winch Gate for some time.

@startuml
node "NeL CVS" as NeLCVS
node "Ryzom CVS" as RyzomCVS
RyzomCVS -> NeLCVS
node "OpenNeL SVN" as OpenNeLSVN
NeLCVS -> OpenNeLSVN
node "Ryzom Core SVN" as RyzomCoreSVN
node "Ryzom Private SVN" as RyzomPrivateSVN
OpenNeLSVN -> RyzomCoreSVN
RyzomCVS -> RyzomCoreSVN
RyzomCVS -> RyzomPrivateSVN
node "Ryzom Core Hg" as RyzomCoreHg
node "Ryzom Server Hg" as RyzomServerHg
RyzomCoreSVN -> RyzomCoreHg
RyzomPrivateSVN -> RyzomServerHg
node "Ryzom Core Git" as RyzomCoreGit
node "Ryzom Forge Server Git" as RyzomForgeServerGit
RyzomCoreHg -> RyzomCoreGit
RyzomServerHg -> RyzomForgeServerGit
RyzomForgeServerGit -> RyzomCoreGit
@enduml
