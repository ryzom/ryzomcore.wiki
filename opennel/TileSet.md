---
title: Tile Set
description: 
published: true
date: 2022-03-10T10:50:56.865Z
tags: 
editor: markdown
dateCreated: 2022-03-10T10:50:56.865Z
---

## Introduction

A [TileSet](TileSet) is part of the [TileBank](TileBank). There are several [TileSet](TileSet) in a [TileBank](TileBank). A [TileSet](TileSet) is a kind of material (like grass, wood, rock).

This material is divided in small textures (128x128), large textures (256x256) and transition textures (128x128 alpha).

## Small and Large Textures

A tile in the NeL landscape is a bitmap with a size of 128x128\. A patch can have 2x2 tiles, 4x4 tiles, 8x8 tiles and 16x16 tiles. But to have bitmaps with a better quality, we can use larges textures (256x256) as 4 tiles.

In the painter plugin, you can choose to paint 128x128 bitmaps or 256x256 bitmaps. The pixel ratio stays the same.

All the textures have two channels: diffuse and additive. We use a bitmap for diffuse and another one for additive.

## Transition Textures

Transition textures are used to make smooth Tileset changes. To do this, we have a set of 48 transition textures. With this set, we can make all transition we want with some diversity (two type of transitions are randomly choosen to increase diversity).

Transition textures are bitmaps of 128x128 pixel with a third channel: an alpha channel. This channel is a grayscale bitmap. It is used to make the transition like this:

![tile_layers.png](/nel/3d/tile_bank/tile_layers.png)

![merged.png](/nel/3d/tile_bank/merged.png)

Here is the transitions set:

![tile_bank_html_7f255931.jpg](/nel/tile_bank_html_7f255931.jpg)

This is the 48 alpha bitmaps you need to build your bank.

Orange pixels are alpha=255 and black pixels are alpha=0\.

In fact, you only need to draw 12 alpha bitmaps to fill this bank. The others are computed with a rotation. Here is the 12 alpha bitmaps you really need:

![tile_bank_html_m637dd59a.jpg](/nel/tile_bank_html_m637dd59a.jpg)

The batchload function of tile\_edit.exe load all the alpha transitions in one shot. To use the batchload function, the alpha bitmaps must have a name like wood\_alpha00.tga, wood\_alpha01.tga. The number of a transition tile is given by its position in the previous set. The first (left, top) is number 00, and so on, first to the right then to the bottom.

## Bitmap Check

To avoid bilinear discontinuity using tiles, tile\_edit.exe performs some checks to be sure bilinear filtering will work.

Each time you add a bitmap in tile\_edit.exe, by drag and drop or with the "add" or "replace" functions, the program checks the tile pixels. The tiles must follow whose rules:

1. 128x128 bitmaps must have the same top and bottom pixel row.
2. 128x128 bitmaps must have the same left and right pixel column.
3. 256x256 bitmaps must have two times the 128x128 pixel row at top and bottom.
4. 256x256 bitmaps must have two times the 128x128 pixel column at left and right.
5. Two transitions with the same kind of border must have same pixel border. For example, check the transition 0 right border and transition 1 left border. They have the same type. So, the right pixel column of transition 0 must be the same than the left pixel column of transition 1\.

You can see in the above picture a 128x128 bitmap with its U and V pixel borders and a 256x256 bitmap with the double U and V pixel border.

![tile_uv_128.png](/nel/3d/tile_bank/tile_uv_128.png)

![tile_uv_256.png](/nel/3d/tile_bank/tile_uv_256.png)
