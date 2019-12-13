---
title: Switchboard Proposal
description: 
published: true
date: 2019-12-13T03:36:11.513Z
tags: 
---

Based on the shown need to include multiple services, dynamically instanced, within the same executable process; the demonstrated simplicity of the NeL Network Services' messaging and Naming Service mechanism; and the usability issues of the module system that was introduced alongside Ring; this document proposes a new networking protocol and complementary utilities to simplify the development and management of Ryzom services.

The current goal of this new protocol is to...
* multiplex multiple services, or interfaces, over each single connection,
* add a security handshake, 
* be more friendly towards modern web programming languages,
* remain a low overhead protocol,
* provide a compatiblity bridge utility service between old services,

# Background

In the current NeL network services, each server executable contains a single service with a set of message callbacks it will respond to. Each service connects with the Naming Service in order to discover other services. Messages are sent simply by naming the target service, and providing the message name. The system is inherently low-configuration, as theoretically only the NS needs to be provided for a service to join the cluster.