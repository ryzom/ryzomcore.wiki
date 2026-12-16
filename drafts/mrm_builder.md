---
title: The MRM Builder
description: How NeL builds the levels of a multi-resolution mesh since December 2026 - the cost of a collapse, the guards, the normals of the coarser levels, and what the GPU skinning buffers hold
published: true
date: 2026-12-17T00:00:00.000Z
tags:
editor: markdown
dateCreated: 2026-12-17T00:00:00.000Z
---

A multi-resolution mesh (MRM) is a mesh with a list of coarser levels that the engine picks by distance and blends between (the geomorph). The levels are built once, at export, by `CMRMBuilder` (`nel/src/3d/mrm_builder.cpp`): it collapses edges of the mesh one by one until a level has the face count asked for, level after level. This page describes the builder as it is in Ryzom Core since December 2026 and what changed against the original one. The node properties that turn MRM on and set the number of levels are on the [plug-in page](/graphics/plugin_max).

A shape exported before this change keeps its levels until it is exported again: the levels are stored in the shape.

# What changed, in short

The original builder chose the next edge by its length times the curvature of the faces around it, measured on the mesh as it was at that moment, and moved the collapsed vertex to the middle of the edge. Error added up unseen: a level could pull a surface far from the original, turn faces over, push one surface through another (the inside of a mouth through the lips) and shear a texture.

The builder now measures every collapse against the mesh it began with, keeps one of the two vertices of an edge where it is, and holds back collapses that would break the surface. Measured over the 667 MRM shapes of the Ryzom Core assets, all levels:

| | original builder | builder now |
|---|---|---|
| mean distance of a level to the original surface | 0.0104 | 0.0058 |
| largest distance | 0.060 | 0.028 |
| silhouette difference (mean over views) | 0.124 | 0.071 |
| faces passing through other faces below the finest level (shapes with any) | 13,092 pairs (364) | 391 pairs (75) |
| vertices in the vertex buffers | 100% | 83.5% (skinned characters 80.9%) |

A build takes about two and a half times as long as before (the whole asset set: under a minute before, a little over two minutes now).

# The cost of a collapse

The edge with the lowest cost collapses next. The cost of an edge is the sum of three parts (`computeEdgeCost`):

- **The features.** Every vertex carries a quadric: the sum of the squared distances to a set of planes of the mesh the build began with. The planes are those that hold the features in place: a plane through each open border, border between materials and seam of a UV set (weight 1000 times the squared length of the edge), and through each crease, a seam of the normals or of the colours or an edge whose two faces differ by more than 30 degrees (weight 100). A collapse costs the quadric error of the vertex it makes, so a border slides along itself before it moves sideways.
- **The surface.** Every vertex remembers the original vertices that were collapsed into it. A collapse costs the square of the largest distance from those original vertices to the faces the collapse leaves, times the area they stand for (`edgeBound`, weight `NL3D_MRM_BOUND_WEIGHT`). This is a bound on how far the level is from the original surface, and it does not grow unseen over several collapses.
- **The length.** A very small part of the squared length of the edge, which orders the collapses of flat areas by size.

A collapse that would drag a texture costs at least the length of its edge (`edgeDragsUv`): where the vertex that goes has a corner across a UV seam or a border of materials, that corner keeps its texture coordinate but moves to the place of the vertex kept, and the texels move by the length of the edge although the surface hardly changes. Before this rule the painted iris of some faces sheared at the middle levels.

The edges of a mesh interface (the ring where two parts of a character meet) still collapse in the order the interface gives, the same in every build.

# The vertex a collapse keeps

A collapse keeps one end of its edge where it is, the end with the lesser error, and moves the other onto it. The original builder moved both to the middle. Keeping an end keeps the values of that vertex as they were (position, normal, texture coordinates, skin weights, blend shape moves), so a coarser level shares vertices with the finer one, which is where the smaller vertex buffers come from.

# The guards

A collapse that would break the surface is not refused, it waits behind every collapse that breaks nothing (its cost is put in a later tier), so a level always reaches its face count. A collapse waits when it would:

- **turn a face over** (the normal of a face it keeps turns by more than about 78 degrees), in space or in a UV set;
- **break the link condition** (pinch the surface into a non-manifold shape);
- **make a face cross another face** it did not cross before;
- **let a hidden inner surface be seen**: a face whose three vertices cannot be seen from outside in the original mesh (tested with 96 rays over the sphere) must not get a line of sight to the outside. This is what keeps the inside of a mouth behind the lips.

# The normals of a coarser level

The vertex a collapse keeps carries the normal of its place in the finer mesh. Where the faces around it in the coarser mesh have turned away from that normal by more than 30 degrees (`NL3D_MRM_NORMAL_KEEP_COS`), the normal is made again from those faces, weighted by their area; a nearer normal stays, so that the level adds no vertex for it. Without this a collapsed fold leaves a dark band.

A blend shape keeps the move of its normal (its normal less the mesh's) on top of a normal made again, and its own normal everywhere else. The final build takes two wedges with equal values of the mesh for one, in whatever levels they are, with their blend shape values; a blend shape whose normals were decided on their own would let a coarser level replace the values of a finer one.

# What a build reports

`CMRMBuilder::getLevelStats` gives, per level, what the build did: collapses, how many waited for which guard, collapses across skin weights, collapses that dragged a texture corner, the largest error, and the writes of blend shape values to one final wedge that did not agree. The measurements above were made with it.

# The geomorph on the GPU

A level's geomorph blends each of its vertices from a start (the vertex of the level) to an end (the vertex of the coarser level it collapses to). The CPU skinning path has always skinned the start and the end each with its own bones and weights and blended the two. Since December 2026 the GPU skinning path of the OpenGL 3 driver draws the same:

- every geomorph of a level has a vertex of its own in the GPU buffer, after the vertices no geomorph moves (a start may have two different ends, or be a start in several levels, so it cannot hold one end);
- the end is skinned with its own bones and weights before the blend;
- the buffers are made at the first draw that needs them, not when the shape is loaded;
- a skinned character's GPU vertex is packed into 56 bytes (positions and normals as 16-bit values with a scale, as the shape stores them).

For the 434 skinned character shapes of the assets the GPU buffers take about 39 MiB when all are drawn (47 MiB before the new builder and the packed vertex), and nothing for a shape that is never drawn on that path.

# Open points

- Below the middle levels the painted iris of a face still moves: ordinary collapses inside the eye take away the vertices it is painted on. Keeping it would need the texture itself in the cost.
- Some half-way states of a geomorph still show an inner surface for a moment; the guard tests the levels, not every state between them.
- The thin faces a level makes are more than before (about a tenth of the faces, against 2%).
- Source vertices that are equal in every value of the mesh but moved differently by its blend shapes are one vertex in the result, with the values written last; the original builder did the same.
- The levels are still spaced by face count; spacing them by error would need a new version of the shape stream.
