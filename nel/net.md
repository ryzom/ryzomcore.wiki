---
title: NeL Net
description: Network Library
published: true
date: 2022-03-08T03:04:51.517Z
tags: 
editor: markdown
dateCreated: 2022-03-08T03:00:35.028Z
---

The NeL Net library comprises code for inter-server communication and server-client communication. It also provides implementations of the service executables required by the higher level layers of the code libraries, as part of the [NeL NS](./ns) component.

# Mission Statement

The first objective of NeL Net is to provide a complete data transfer system that abstracts system specific code and provides mechanisms for complete control of bandwidth usage by the application code.

NeL Net has a further objective of providing a complete toolkit, comprising further layers of library code and core service implementations, for the development of performance critical distributed program systems for massively multi user universe servers.

The current [feature requirement list](feature_requirements) for NeL Net corresponds to the application architecture for Nevrax' first product, Ryzom. This notably includes the requirement for a centralised login validation system at a separate geographical location from the universe servers.

A TCP/IP implementation of the low level network layers is fully completed. A UDP implementation may be developed at a later date.

# Sources
* https://web.archive.org/web/20070814142925/http://www.nevrax.org/tikiwiki/tiki-index.php?page=NeLNet
* https://web.archive.org/web/20080905203045/http://www.opennel.org/confluence/display/NEL/NeLNet
* https://web.archive.org/web/20080905202434/http://www.opennel.org/confluence/display/NEL/NeLNetLayers