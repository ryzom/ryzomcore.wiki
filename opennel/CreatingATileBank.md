---
title: Tile Bank Part 2
description: 
published: true
date: 2022-03-10T11:38:53.600Z
tags: 
editor: markdown
dateCreated: 2022-03-10T11:38:50.894Z
---

## Notes

Notes on [TileBank](https://web.archive.org/web/20080905202351/http://www.opennel.org/confluence/display/NEL/TileBank) manager documentation:

* Images Have Red Highlighted Areas To Give Focus To The Area Of Discussion Or Part Of The Interface You Will Interact With.
* Various Details On The Formatting Of Data Required For The [TileBank](https://web.archive.org/web/20080905202351/http://www.opennel.org/confluence/display/NEL/TileBank) Manager Are Located In The Appendices.
* A Glossary Of Terms Is Provided In The Appendices Of This Document.
* A .doc file version of this tutorial can be found \*\* HERE \*\*

## Step 1 - Adding a Land

Adding a land just needs you to enter the name you want to call the land.

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_step_a.png)

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_step_b.png)

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_step_c.png)

## Step 2 - Adding a tile set

Adding a [TileSet](https://web.archive.org/web/20080905202351/http://www.opennel.org/confluence/display/NEL/TileSet) requires you to enter a name too.

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_step_d.png)

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_step_b.png)

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_step_c.png)

## Step 3 - Editing a tile set

This might be the most important part. After you click on the lower edit [TileSet](https://web.archive.org/web/20080905202351/http://www.opennel.org/confluence/display/NEL/TileSet) button you get the tile bank manager. Here you can add any type of tiles you need for drawing them to a landscape. When you have opened the manager this brings us directly to Step4\.

Unable to render embedded object: File (tile\_bank\_manager\_edit\_tileset.png) not found.

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_add_bank.png)

## Step 4 - Adding tiles to a tile set

On the left side of this editor dialog you will find five groups of radio buttons.

* Texture allows you to select the type of texture you want to add or modify.
* Size allows you to alter the size the textures are displayed as in the editor.
* Texte info lets you choose whether you want to see the filename or the index number of the tile displayed under each image.
* Tiles allows you to switch between the size, alpha and displacement tile types for adding or modification
* Subtileset is deprecated and can be safely ignored.

NOTE: Transitions are alpha maps for merging and overlapping between different [TileSet](https://web.archive.org/web/20080905202351/http://www.opennel.org/confluence/display/NEL/TileSet)s.

NOTE: Displacements are for making the landscape a bit more non-uniform.

The first you should add some textures start with Diffuse and the size of the texture (128x128 or 256x256) depending on the size of your TGA file.

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_add_diffuse.png)

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_add_diffuse_128.png)

Now right click on the large empty area of the window and left click the Add option on the menu that pops up.

Using the file dialog that is opened browse for the TGA tile image you want to add to the tile set.

NOTE: The TGA images must be saved as uncompressed!

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_add_menu.png)

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_step_xxx.png)

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_batch_load.png)

After we have added the diffuse and additive tiles we need to add transitions for your texture types.

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_add_transitions.png)

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_add_diffuse_transitions.png)

Now you select the tile slot you wish to alter.

tile\_bank\_manager\_add\_diffuse\_transitions\_tile.png

Rright click and choose Replace from the menu that pops up.

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_replace_tile.png)

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_step_xxxx.png)

Using the file dialog that is opened browse for the TGA tile image you want to add to the tile set.

tile\_bank\_manager\_batch\_load.png

You add the alpha maps with the same method.

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_add_alpha_transitions.png)

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_add_alpha_transitions_tile.png)

You add the displacement maps with the same method.

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_add_displacement.png)

## Step 5 - Assigning tile set order to a land

After you have successfully edited a [TileSet](https://web.archive.org/web/20080905202351/http://www.opennel.org/confluence/display/NEL/TileSet) you need to add this [TileSet](https://web.archive.org/web/20080905202351/http://www.opennel.org/confluence/display/NEL/TileSet) to your land.

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_edit_land.png)

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_add_tileset_to_land_a.png)

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_add_tileset_to_land_b.png)

![](https://web.archive.org/web/20080905202351im_/http://www.opennel.org/confluence/download/attachments/196675/tile_bank_manager_add_tileset_to_land_c.png)

## Glossary of Terms

* [TileBank](https://web.archive.org/web/20080905202351/http://www.opennel.org/confluence/display/NEL/TileBank) : A Group Of Lands
* Land : An Ordered Group Of [TileSet](https://web.archive.org/web/20080905202351/http://www.opennel.org/confluence/display/NEL/TileSet)s?
* [TileSet](https://web.archive.org/web/20080905202351/http://www.opennel.org/confluence/display/NEL/TileSet) : A Group Of Tiles
* Tile : A 128x128 Or 256x256 Pixel Square Image Block Of Terrain Surface
* TGA : The Native Format Required For Tiles
* DDS : The Compressed Converted Form Of Tiles ( Direct Draw Surface )
* Alpha : A Unit Of Opacity Defining A Level Of Transparency An Image Has