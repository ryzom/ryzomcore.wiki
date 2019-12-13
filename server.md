---
title: NeL and Ryzom Core Server Reference
description: 
published: true
date: 2019-12-13T00:53:12.456Z
tags: 
---

Programming reference for all NeL, NeLNS, and Ryzom Core services.

# Services

## Management

* [**NS** - _Naming Service_](ns): Announces availability of services to each other by name, essential for services to reach each other easily. Used for services within a single shard.
* [**AS** - _Admin Service_](as): Provides an interface between the web administration and services. Also currently implements the AES, the Admin Executor Service, which provides local access to each physical machine.
* [**WS** - _Welcome Service_](ws): Interface between web login and frontend services. Specifies shard availability.

## Utility

* [**TICKS** - _Tick Service_](ts): Synchronize time between services.
* [**MS** - _Mirror Service_](ms): Provides Structure-of-Arrays shared memory to local processes, mirrors the same accross all physical machines in the shard. Used for entity visual properties, and fame tables of players, guilds, (tribes?) and civilizations.

## Gameplay

* AIS
* EGS

# Developer Notes

There's some duplication in the upper level mechanism for 'service modules' with the service system. It's quite weird. We may need to refactor the whole NLNET.