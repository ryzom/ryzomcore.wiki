---
title: Procedural Tribe Camp Layout
description: 
published: true
date: 2019-12-02T04:57:40.619Z
tags: 
---

In order to implement dynamic tribes, we need a mechanism to build the layout of tribe camps dynamically, based on leveldesign parameters, with customized behaviour per tribe.

This document describes a procedure based on hexagonal tiles, creating a reasonably organic look, as shown in the following example sketch of it's final output.

![camp_layout.png](/extended/camp_layout.png)

# Placement procedure

> Todo: Illustrate this.

The _hex tiles_ are laid out automatically onto the continent using World Editor. Tiles on land without walkable area are automatically removed. A displacement map or noise function may be used to make the grid non-uniform, and more organic looking. Tile placement may be further adjusted by the level designer.

Each tribe has an initial starting position that is specified by the leveldesigner, and a seed value used for deterministic randomization. Every step in the camp placement process advances the seed.

A leveldesigner may place zones using World Editor to specify prefered building areas, as well as zones to specify prefered guarding areas. (And roads in the landscape for tribe members to follow when they happen to pass through.)

# Types of Tiles

* **Camp Tiles**: Tiles which are part of the camp, connecting to other camp tiles.
* **Guard Tiles**: Tiles which are outside of the camp, containing a guard unit. These are lighter in dressing than Camp tiles, and can be directly upgraded to a camp tile with guard function.

## Camp Tiles

## Guard Tiles

These tiles are spawned at a distance outside of the tribe camp, depending on the tribe design.

Following the same design rules as the Camp tiles, but without the fence or gate dressing. The tile is forced to have one _wide_ area, with the three gates all on one side.

Once a camp grows to contain a guard tile, it can be upgraded to a camp tile. The camp follows the same rules with the gate of the new camp tile connecting to one of the gates of the guard tile.

# Notes

Mobs should not respawn within tribe camps. Need a mechanism to tell the AIS not to respawn mobs within specific zones. Perhaps one tile around the camp needs to be free, to be safe.

Need a mechanism to have NPCs, that are instructed to go from one point to another, automatically _snap_ to any roads that happen to be practical on the way.