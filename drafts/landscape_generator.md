---
title: NeL Landscape Generator
description: 
published: true
date: 2022-03-15T01:52:04.309Z
tags: 
editor: markdown
dateCreated: 2022-03-15T01:51:27.742Z
---

# User Input

The user may provide a heightmap, either generated or hand drawn.

Alternatively, the user may provide a mesh, which will be used to generate a heightmap from the top and bottom views. This is useful for generating caves and canopies with reliable dimensions.

Adjustment of gamma and offset to fine-tune the result of hand drawn heightmaps.

# Final Output

A top surface, and optionally a bottom surface, with consistent density, and only quad surfaces.

The surfaces shall be automatically refined with bezier splines.

The artist may still need to merge multiple surfaces for more complex terrain designs, this should be straightforward.