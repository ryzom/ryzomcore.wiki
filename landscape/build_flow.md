---
title: Landscape Build Flow
description: 
published: true
date: 2019-11-26T02:14:47.975Z
tags: 
---

The build flow is separated into two parts. Ecosystem and continent. Smaller continents may depends on assets from main continents, such as tree shapes.

Flora shapes such as trees are part of continent, rather than ecosystem, for some reason.

# Ecosystem

## Export
@startuml
package "Ligo Bricks (Ecosystem)" {
actor "Ligo Bricks Artist\nUsing 3ds Max and Photoshop" as LigoArtist
package "Ligo 3ds Max Assets" {
node ".../ligo/ecosystem/max/*.max\n- Ligo Brick 3ds Max Files" as LigoMax
node ".../ligo/ecosystem/zonebitmaps/*.tga\n- Ligo Brick Image" as LigoTga
LigoArtist -d-> LigoMax: Create
LigoArtist <-d-> LigoTga: Adjust
LigoMax -r-> LigoTga: Generate
}
package "Exported Ligo Bricks" {
node "ligo_es/cmb/*.cmb\n- Ligo Village CMBs" as LigoCmb
node "ligo_es/ig/*.ig\n- Ligo Brick IGs\n- Village IGs" as LigoIg
node "ligo_es/zoneligos/*.ligozone\n- Ligo Brick Info" as LigoBrick
node "ligo_es/zones/*.zone\n- Ligo Brick Zones" as LigoZone
LigoMax -d-> LigoCmb: Export
LigoMax -d-> LigoIg: Export
LigoMax -d-> LigoBrick: Export
LigoMax -d-> LigoZone: Export
}
package "Exported Shapes for Ligo Bricks" {
node "shape_not_optimized/*.shape\n- Shape from bricks" as ShapeNotOpt
node "shape_lightmap_not_optimized/*.tga\n- Lightmap for shape" as LmNotOpt
LigoMax -d-> ShapeNotOpt: Export
LigoMax -d-> LmNotOpt: Export (Should be build...)
}
}
@enduml

# Continent