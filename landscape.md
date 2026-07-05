---
title: Landscape
description: 
published: true
date: 2023-03-16T22:54:34.578Z
tags: 
editor: markdown
dateCreated: 2019-11-25T09:43:08.313Z
---

# Creation Tools

## NeL Tile Editor

Tiling textures for a NeL landscape can be created in any graphics program, and imported using the Tile Editor tool. Landscape diffuse tiles are authored at 127 by 127px, and 254 by 254px. The image border must be duplicated every 128th line, forming 128 by 128px and 256 by 256px final textures, to allow interpolation to work correctly when the textures are in a mixed texture atlas. A 256px texture is technically equivalent to 4 textures of 128px that have their own design on the shared edges. <!-- Can this be avoided using modern sparse texture techniques? --> Alpha map tiles are used to transition between two diffuse tiles, and are likewise 128 by 128px. The same requirement of duplicate edges applies to all matching edges of the transition maps. Coarse displacement tiles of 32 by 32px can be used as bump maps that will be applied by the landscape lightmapper to give the landscape a rougher and more varied texture at a distance. A tile set can have a microvegetation set attached to it. <!-- Keep this more brief. -->

<!-- Doc landscape creation from artist perpsective. Tile bank -->

* [What are tile banks and tile sets](tile_bank)

### Textures
* [How to create textures for the tile bank](tile_textures)
* [Creating the tile bank](tile_bank_create)
* [Notes on transition tiles](tile_transitions)

### Microvegetation
* [Adding microvegetation sets](veget_set)

## Autodesk 3ds Max

The only currently available software to create NeL landscape is 3ds Max. A standalone landscape editing tool is pending. <!-- Keep this very brief. -->

<!-- ligo bricks modeling, pacs collision in villages -->

### Landscape geometry

Landscapes in NeL are created using Bézier patches, which are more flexible than a height field and can do things like make creases, concave elevations, holes and more. While texture tiles are painted at a fixed subdivision level, the patch mesh itself can have varying levels of subdivision for modeling more detail into the landscape where needed. <!-- Keep this brief. -->

* [How to create a NeL landscape](zone_create)
* [Creating a landscape using the Neverborn Create Matrix script](zone_create_matrix)

### Texture painting

A landscape can be painted using one tile bank. The painter tool will randomly pick diffuse textures from a tile set, and use the transition textures to fade between the different materials. A bump displacement can also be selected to add roughness to the far terrain lightmapping, and nearby terrain subdivision. In addition, vertex coloring can be painted on, to increase the terrain's color and texture variety. <!-- Keep this brief. -->

* [Painting the landscape texture placement](zone_painter)

### Static scene construction

Static scenery can be added into a 3ds Max zone. Usually, the meshes are prepared in a separate file, and XRef'd into the zone scene. Large unique constructions may opt to be lightmapped. This implies that each instance will end up having it's own mesh copy with the lightmap's UVs applied. Small repetitive meshes, such as street lights and other small clutter may opt to use real-time lighting instead, be included as vegetation, or alternatively be added at runtime as a dynamic entity by the game implementation. At the moment, only non-moving scenery can have fully walkable collision areas.

* [How to create collisions in a landscape](collisions_create)

<!-- Instance groups -->
<!-- Light mapping -->

### Flora or vegetation

NeL offers several features specific to rendering trees, such as radial normals and wind swaying effects. Additionally, LOD billboarding can be used to efficiently render a large number of trees, plants, and other static items such as signboards at a far distance. <!-- Keep this brief. -->

* [Anatomy of a tree](tree_anatomy)
* [Rendering the billboard LOD for vegetation](lod_vegetations)

For microvegetation, see the Tile Editor above.

### Water

Bodies of water are flat convex meshes carrying the NeL water material. They render with animated bump-mapped reflections — painted environment maps, or realtime planar reflections of the scene on capable hardware. <!-- Keep this brief. -->

* [Creating water surfaces](water_create)

# Ligo Brick Tools

## World Editor

<!-- Sorta Ryzom Core but Ligo is NeL, so it should be transfered to NeL as far as landscape creation is concerned. Leveldesign is another topic. -->

* [Introduction to Ligo bricks](ligo_bricks)

## Object Viewer Qt

<!-- OVQT has World Editor stuff. Landscape docs only here! -->

* [Video Tutorials](ovqt/video_tutorials)

# Implementation Guides

<!-- setting up the build pipeline for the ecosystem (tile bank), arrangement in world editor, build pipeline for continent (zone), flora prim placement, sound placement, etc -->

> Todo.
{.is-danger}

# Technical Notes

* [Build Flow](build_flow)
* [Landscape generation pipeline](generation_pipeline)
