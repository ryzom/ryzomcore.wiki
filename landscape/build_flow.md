---
title: Landscape Build Flow
description: 
published: true
date: 2019-11-26T01:53:49.270Z
tags: 
---

The build flow is separated into two parts. Ecosystem and continent. Smaller continents may depends on assets from main continents, such as tree shapes.

Flora shapes such as trees are part of continent, rather than ecosystem, for some reason.

# Ecosystem

## Export
@startuml
node "W:/database/ligo/{ecosystem}/max/*.max\n- Ligo Brick 3ds Max Files" as LigoMax
node "ligo\_es/cmb/*.cmb\n- Ligo Village CMBs" as LigoCmb
node "ligo\_es/ig/*.ig\n- Ligo Brick IGs\n- Village IGs" as LigoIg
node "ligo\_es/zoneligos/*.ligozone\n- Ligo Bricks Info" as LigoBrick
node "ligo\_es/zones/*.zone\n- Ligo Brick Zones" as LigoZone
LigoMax -> LigoCmb
LigoMax -> LigoIg
LigoMax -> LigoBrick
LigoMax -> LigoZone
@enduml

# Continent