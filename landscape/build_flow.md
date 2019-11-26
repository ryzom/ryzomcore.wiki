---
title: Landscape Build Flow
description: 
published: true
date: 2019-11-26T01:56:39.164Z
tags: 
---

The build flow is separated into two parts. Ecosystem and continent. Smaller continents may depends on assets from main continents, such as tree shapes.

Flora shapes such as trees are part of continent, rather than ecosystem, for some reason.

# Ecosystem

## Export
@startuml
down
node "W:/database/ligo/ecosystem/max/*.max\n- Ligo Brick 3ds Max Files" as LigoMax
node "ligo_es/cmb/*.cmb\n- Ligo Village CMBs" as LigoCmb
node "ligo_es/ig/*.ig\n- Ligo Brick IGs\n- Village IGs" as LigoIg
node "ligo_es/zoneligos/*.ligozone\n- Ligo Bricks Info" as LigoBrick
node "ligo_es/zones/*.zone\n- Ligo Brick Zones" as LigoZone
LigoMax -> LigoCmb
LigoMax -> LigoIg
LigoMax -> LigoBrick
LigoMax -> LigoZone
@enduml

# Continent