---
title: Landscape Build Flow
description: 
published: true
date: 2019-11-26T01:51:40.362Z
tags: 
---

The build flow is separated into two parts. Ecosystem and continent. Smaller continents may depends on assets from main continents, such as tree shapes.

Flora shapes such as trees are part of continent, rather than ecosystem, for some reason.

# Ecosystem

## Export
@startuml
node "W:/database/ligo/{ecosystem}/max/*.max\n- Ligo Brick 3ds Max Files" as LigoMax
node [ligo\_es/cmb/*.cmb\n- Ligo CMB] as LigoCmb
node [ligo\_es/ig/*.ig\n- Ligo Brick IGs\n- Village IGs] as LigoIg
LigoMax -> LigoCmb
LigoMax -> LigoIg
@enduml

# Continent