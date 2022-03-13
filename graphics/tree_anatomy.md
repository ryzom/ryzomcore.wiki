---
title: Anatomy of a tree
description: 
published: true
date: 2022-03-12T10:44:01.271Z
tags: 
editor: markdown
dateCreated: 2022-03-12T10:43:57.533Z
---

![aoat010621.jpg](/nel/3d/vegetation/aoat010621.jpg)

![treed0621.jpg](/nel/3d/vegetation/treed0621.jpg)

## 1\. JU\_S3\_Bush\_tree\_X

This is the low level mesh that the tree will fade to as the distance of the camera expands.

The picture is just a simple front and side camera render and the naked eye will not be able to tell the difference at runtime.

It is attached to the JU\_S3\_Bush\_tree's "LOD" node in its "Node Property's" window.

> Smooth group 30 is set to BushtreeDummyX under its node property's._
{.is-info}

![aoat050621.jpg](/nel/3d/vegetation/aoat050621.jpg)

## 2\. PACS Cyl01

This is the collision mesh.

> Clusterize is checked under its node property's._
{.is-info}

## 3\. JU\_S3\_Bush\_tree

This is the main mesh.

The mesh is weight painted using the NeL\_Tree\_Painter plugin for MAX, Darker color is harder and lighter color gradient is more "Bendable".

You can adjust its wind property's under its "VertexProgram" tab in its Node.

You can test and view the wind in the Object Viewer plugin for max, Also you can export it as a .shape and view it using OVQT.

> Smooth group 30 is set to BushtreeDummy under its node property's._
{.is-info}

![aoat020621.jpg](/nel/3d/vegetation/aoat020621.jpg)

![aoat030621.jpg](/nel/3d/vegetation/aoat030621.jpg)

![aoat040621.jpg](/nel/3d/vegetation/aoat040621.jpg)

## 4\. BushtreeDummy

_Note From SFB\>_

> _<sfb\> ChrisNewman: BushtreeDummy is set to Smoothing Group 30 on the tree_
> _<sfb\> ChrisNewman: BushtreeDummyX is set to Smoothing Gruop 30 on the billboard._
> _<sfb\> ChrisNewman: Select the tree object, go to the modifiers tab, click on Editable Mesh (_
> _<sfb\> ChrisNewman: Tell it that you don't care that Nel Vertex Tree Painterwhatever is applied above it_
> _<sfb\> Then change the sub-object mode to face_
> _<sfb\> ChrisNewman: Then scroll all the way to the Smoothing Groups rollout_
> _<sfb\> ChrisNewman: Click "Select By SG" and then choose 30 and hit OK_
> _<sfb\> ChrisNewman: The faces which have been assigned smoothing group 30 are now highlighted in red._
> _<sfb\> ChrisNewman: When you export this object the exporter will look at the node properties_
> _<sfb\> ChrisNewman: Then it will see that you've choosen an object for a smoothign group_
> _<sfb\> ChrisNewman: So as it is building the exported mesh if that face has a smoothing gruop set and that smoothing group is 29, 30, 31 or 32 it will look at those node properties to find the name of the object for that smoothign group (BushtreeDummy in this case)_
> _<sfb\> ChrisNewman: Then take the PIVOT of that object and point the normal of the faces of that smoothing group away from that pivot for lighting._
> _<sfb\> ChrisNewman: It's poor man's radial normals._
> _<sfb\> ChrisNewman: Where the BushtreeDummy is the center of the sphere._
> _<sfb\> ChrisNewman: So it really is completely unrelated to the tree technology other than that you typically want the normals of the leaves pointing away from the trunk for lighting purposes._
> _Note\> Clusterize is checked under its node property's._

## 5\. BushtreeDummyX

See above.