---
title: Graphics
description: 
published: true
date: 2022-03-13T05:56:21.937Z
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

> TODO
{.is-danger}

### Shader material effects

Using the NeL Material plugin, several special effects such as cube map reflections and a water shader can be configured. A wide selection of material parameters can also be animated to create waterfall effects, for example.

> TODO
{.is-danger}

### Vegetations

NeL offers several features specific to rendering trees, such as radial normals and wind swaying effects. Additionally, LOD billboarding can be used to efficiently render a large number of trees, plants, and other static items such as signboards at a far distance.

* [Anatomy of a tree](tree_anatomy)
* [Rendering the billboard LOD for vegetation](lod_vegetations)

## Other 3D Software

To use other 3D modeling software, such as Blender, you do **not** need any additional plugins. Files from Blender can be directly exported by the tools included in the build pipeline, as part of the automated export processes. At the moment this does not allow you to take advantage of any NeL specific features. Animation exporting is currently not supported yet.

Stand-alone utilities to take advantage of NeL features, without relying on any particular 3D modeling software, are pending.

## NeL Object Viewer
* [Basic operation of Object Viewer](object_viewer)
* [Creating particle systems using Object Viewer](particle_system)

# Implementation Guides

## Equipment

* [Add craftable equipment](add_craftable_equipment)

# See also

* [NeL 3D](/nel/3d)
* [Landscape](/landscape)
