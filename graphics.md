---
title: Graphics
description: 
published: true
date: 2023-10-14T18:26:52.633Z
tags: 
editor: markdown
dateCreated: 2019-11-25T09:42:26.934Z
---

# Creation Tools

## Autodesk 3ds Max

The Ryzom world was originally built using 3ds Max 3.1 CS as the 3D modeling software. Using any version of 3ds Max is currently the only feasible option to take advantage of all NeL-specific features.

* [Introduction to the NeL Plugins for 3ds Max](plugin_max)
* [3ds Max 9 on Linux using Wine](max9_linux_wine)
* [Convert NeL Material to Standard (Legacy) material](convert_stdmtl)

### Characters, Skeletons and Animations

Characters, consisting of either one model or multiple models with a common interface, can be animated using a skeleton, as well as using morph targets. A multi-resolution-mesh algorithm takes care of smooth LOD balancing, to allow for battles between a large number of players and creatures.

> Todo.
{.is-danger}

### Shader material effects

Using the NeL Material plugin, several special effects such as cube map reflections and a water shader can be configured. A wide selection of material parameters can also be animated to create waterfall effects, for example.

> Todo.
{.is-danger}

## Other 3D Software

To use other 3D modeling software, such as Blender, you do **not** need any additional plugins. Files from Blender can be *directly exported* by the Assimp-based mesh export tool included in the build pipeline, as part of the automated export processes.

At the moment this does not allow you to take advantage of any NeL specific features. Animation exporting is currently not supported yet. Stand-alone utilities to take advantage of NeL features, without relying on any particular 3D modeling software, are pending.

Some people converted the assets to [iqm](https://bitbucket.org/ccxvii/ryzom-assets/src/master/) and [blend](https://sourceforge.net/projects/ryzomblend/) files, but these assets are not verified by the ryzom core community.

<!-- Todo: Document how to enable assimp tooling in the pipeline -->
<!-- Todo: Link to NeL 3D tool documentation -->

## NeL Material Editor
* [NeL Material Editor](material_editor): open a .max file or another model of the graphics folder without 3ds Max, assign materials to its nodes, edit its NeL materials, and preview them with the lights and lightmaps of the game

## NeL Object Viewer
* [Basic operation of Object Viewer](object_viewer)
* [Creating particle systems using Object Viewer](particle_system)

## NeL Object Viewer Qt
* [Features](ovqt)
* [Video Tutorials](ovqt/video_tutorials)
* [Particle Editor](ovqt/particle_editor)

# Implementation Guides

> Todo.
{.is-danger}

## Equipment

* [Add craftable equipment](add_craftable_equipment)

# See also

* [NeL 3D](/nel/3d)
* [Landscape](/landscape)
