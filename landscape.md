---
title: Landscape
description: 
published: true
date: 2022-03-13T02:25:14.134Z
tags: 
editor: markdown
dateCreated: 2019-11-25T09:43:08.313Z
---

# Creation Tools

## Tile Edit



## Autodesk 3ds Max

The only currently available software to create NeL landscape is 3ds Max. A standalone landscape editing tool is pending.

<!-- Doc landscape creation from artist perpsective. Tile bank, ligo bricks modeling, pacs collision in villages -->

### Landscape geometry

Landscapes in NeL are created using Bézier patches, which are more flexible than a height field and can do things like make creases, concave elevations, holes and more. While texture tiles are painted at a fixed subdivision level, the patch mesh itself can have varying levels of subdivision for modeling more detail into the landscape.

* [How to create a NeL landscape](zone_create)
* [Creating a landscape using the Neverborn Create Matrix script](zone_create_matrix)

# Implementation Guides

<!-- arrangement in world editor, flora prim placement, etc -->

> TODO
{.is-danger}

# Technical Notes

* [Build Flow](build_flow)
* [Landscape generation pipeline](generation_pipeline)
