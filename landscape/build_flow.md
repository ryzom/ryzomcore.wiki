---
title: Landscape Build Flow
description: 
published: true
date: 2019-11-26T01:49:08.069Z
tags: 
---

The build flow is separated into two parts. Ecosystem and continent. Smaller continents may depends on assets from main continents, such as tree shapes.

Flora shapes such as trees are part of continent, rather than ecosystem, for some reason.

# Ecosystem

## Export
@startuml
[W:/database/ligo/\<ecosystem>/max/\*.max\nLigo Brick 3ds Max Files] as LigoMax
[ligo\_es/cmb/*.cmb\nLigo CMB] as LigoCmb
[ligo\_es/ig/*.ig\nLigo Brick IGs\nVillage IGs] as LigoIg
LigoMax -> LigoCmb
LigoMax -> LigoIg
@enduml

# Continent