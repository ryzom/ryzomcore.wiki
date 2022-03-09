---
title: Repository History
description: 
published: true
date: 2022-03-09T02:15:51.063Z
tags: 
editor: markdown
dateCreated: 2022-03-06T04:11:09.200Z
---

The original NeL CVS was a subset of the Ryzom CVS used at Nevrax. This subset forked to OpenNeL. A subset of the full repository was brought in when the project renamed to Ryzom Core. A private fork for the server was kept by Winch Gate for some time, which remains as a separate server repository that complicates merges.

@startuml
node "NeL CVS" as NeLCVS
node "Ryzom CVS" as RyzomCVS
RyzomCVS -l-> NeLCVS
node "OpenNeL SVN" as OpenNeLSVN
NeLCVS -d-> OpenNeLSVN
node "NeL SVN" as NeLSVN
OpenNeLSVN -d-> NeLSVN
node "Ryzom Private SVN" as RyzomPrivateSVN
RyzomCVS -d-> RyzomPrivateSVN
node "Ryzom Core Hg" as RyzomCoreHg
node "Ryzom Private Server Hg" as RyzomServerHg
RyzomPrivateSVN ---> RyzomCoreHg
NeLSVN -d-> RyzomCoreHg
RyzomPrivateSVN -d-> RyzomServerHg
RyzomCoreHg ...-r-> RyzomServerHg
node "Ryzom Core Git" as RyzomCoreGit
node "Ryzom Forge Server Git" as RyzomForgeServerGit
RyzomCoreHg -d-> RyzomCoreGit
RyzomServerHg -d-> RyzomForgeServerGit
RyzomForgeServerGit ...-l-> RyzomCoreGit
@enduml

Revision history was unfortunately not retained during the transition from CVS to SVN, and during the transition from SVN to Mercurial. The revision history from Mercurial is retained in the current Git repository.

Currently, the Ryzom Core repository contains everything, but the private Server repository is still being used by Winch Gate for some stupid reasons, so we have to merge in their useless changes manually every so often.

Ryzom Core is upstream from the commercial Ryzom game in the repository commit hierarchy. Commit branches based on the downstream commercial Ryzom fork will generally not make it into the open source release without significant efforts. Changes based on the latest Ryzom Core 4 branch (**core4**) can be merged into the commercial game directly (using the **feature/core4-atys** branch).
