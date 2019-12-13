---
title: Switchboard Proposal
description: 
published: true
date: 2019-12-13T03:33:03.024Z
tags: 
---

Based on the shown need to include multiple services, dynamically instanced, within the same executable process; the demonstrated simplicity of the NeL Network Services' messaging and Naming Service mechanism; and the usability issues of the module system that was introduced alongside Ring; this document proposes a new networking protocol and complementary utilities to simplify the development and management of Ryzom services.

The current goal of this new protocol is to...
* multiplex multiple services, or interfaces, over each single connection,
* add a security handshake, 
* be more friendly towards modern web programming languages,
* remain a low overhead protocol,
* provide a compatiblity bridge utility service between old services,