---
title: Landscape Build Flow
description: 
published: true
date: 2019-11-26T02:02:12.588Z
tags: 
---

The build flow is separated into two parts. Ecosystem and continent. Smaller continents may depends on assets from main continents, such as tree shapes.

Flora shapes such as trees are part of continent, rather than ecosystem, for some reason.

# Ecosystem

## Export
@startuml
actor "Ecosystem Artist" as EcosystemArtist
node "W:/database/landscape/ligo/ecosystem/max/*.max\n- Ligo Brick 3ds Max Files" as LigoMax
node "W:/database/landscape/ligo/ecosystem/zonebitmaps/*.tga\n- Ligo Brick Image" as LigoTga
node "ligo_es/cmb/*.cmb\n- Ligo Village CMBs" as LigoCmb
node "ligo_es/ig/*.ig\n- Ligo Brick IGs\n- Village IGs" as LigoIg
node "ligo_es/zoneligos/*.ligozone\n- Ligo Bricks Info" as LigoBrick
node "ligo_es/zones/*.zone\n- Ligo Brick Zones" as LigoZone
EcosystemArtist -d-> LigoMax
EcosystemArtist <-d-> LigoTga
LigoMax -d-> LigoCmb
LigoMax -d-> LigoIg
LigoMax -d-> LigoBrick
LigoMax -d-> LigoZone
LigoMax -r-> LigoTga
@enduml

# Continent