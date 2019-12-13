---
title: NeL and Ryzom Core Server Reference
description: 
published: true
date: 2019-12-13T00:46:40.651Z
tags: 
---

Programming reference for all NeL, NeLNS, and Ryzom Core services.

# Services

## Management

* **NS** - _Naming Service_: Announces availability of services to each other by name, essential for services to reach each other easily. Used for services within a single shard.



# Developer Notes

There's some duplication in the upper level mechanism for 'service modules' with the service system. It's quite weird. We may need to refactor the whole NLNET.