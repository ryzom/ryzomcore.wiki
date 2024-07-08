---
title: NeL and Ryzom Core Server Reference
description: In-depth programming reference for NeL, NeLNS, and Ryzom Core services, covering setup, management, and utilization for development, with instructions on service implementation.
published: true
date: 2023-03-18T00:57:16.605Z
tags: 
editor: markdown
dateCreated: 2019-12-13T00:40:41.205Z
---

Programming reference for all NeL, NeLNS, and Ryzom Core services.

# Setup

* [Development Setup](/development)
* [Production Setup](/production)

# Services

> TODO
{.is-danger}

## Management

* [**NS** - _Naming Service_](ns): Announces availability of services to each other by name, essential for services to reach each other easily. Used for services within a single shard. _(It's like DNS, but realtime.)_
* [**AS** - _Admin Service_](as): Provides an interface between the web administration and services. Also currently implements the AES, the Admin Executor Service, which provides local access to each physical machine.
* [**WS** - _Welcome Service_](ws): Interface between web login and frontend services. Specifies shard availability.

## Utility

* [**TICKS** - _Tick Service_](ts): Synchronize time between services.
* [**MS** - _Mirror Service_](ms): Provides Structure-of-Arrays shared memory to local processes, mirrors the same accross all physical machines in the shard. Used for entity visual properties, and fame tables of players, guilds, (tribes?) and civilizations. _(It's like Redis, but with direct memory access.)_
* [**IOS** - IO Service](ios): Language and string operations.

## Gameplay

* AIS
* [**EGS** - Entities Game Service](egs): Responsible for players, guilds, missions, outposts, combat rules, and frankly too many other things.
* [**FES** - Frontend Service](fes): Player position propagation, network access to clients.
