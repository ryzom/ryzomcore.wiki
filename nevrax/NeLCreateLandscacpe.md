---
title: Creating landscape using 3ds Max
description: 
published: true
date: 2022-03-10T07:26:54.915Z
tags: 
editor: markdown
dateCreated: 2022-03-10T07:26:54.915Z
---

# Creating Landscape using 3DSMAX  

## Summary  
Creating landscape using 3DSMAX for in-game use is comprised of two major parts: art creation and in-game compilation.  
  

## Part One: Art Creation  

### Step One: Create Tiles  
First you must create some tiles for the tilebank.  
  
There are three types of tiles:  

* Diffuse
* Transition
* Displacement  
**Diffuse Tiles**  
These types of tiles will be painted on to the landscape. The individual tile textures are stored in 24bit TGA files in two  
resolutions: _128x128_ and _256x256_  
  
Tiles are grouped by [TileSet](https://web.archive.org/web/20060510191117/http://www.nevrax.org/tikiwiki/tiki-index.php?page=TileSet). Contraints for tiles in the same tileset:  

* The up and down pixel border of tiles must be the same.
* The left and right pixel border of tiles must be the same.  
**Transition Tiles**  
Additionally you will need to make transition tiles to make smooth transitions between tiles. These are 8bit TGA alpha textures that are _128x128_ in resolution.  
You will need at least 12 different rotations for a set and there are a maximum of 48 transitions.  
  
**Displacement Tiles**  
Finally you will need to make displacement tiles. Displacement tiles work like bump maps. They are 8bit TGA files of _32x32_ pixels. Each tileset can have 16 differents displacement tiles.  
  
For more information on creating the various types of tiles, please read: [TileSet](https://web.archive.org/web/20060510191117/http://www.nevrax.org/tikiwiki/tiki-index.php?page=TileSet)  
  

### Step Two: Create a [TileBank](https://web.archive.org/web/20060510191117/http://www.nevrax.org/tikiwiki/tiki-index.php?page=TileBank)  
The tilebank file is edited with _tile\_edit.exe_. You can find this project in CVS at code/nel/tools/3d/tile\_edit  
  

* You will setup your tilesets by listing your bitmaps. Note that pixel checks are made at this step to check constraints describle above.
* You have to list your transition textures. There is a button "batch load" to load all your transition tiles in one time if the file name is normalized ( alpha\_trans\_00.tga alpha\_trans\_01.tga where the number follow the convention gived in tile\_bank.doc).
* You have to list your displacement tiles too.
* You have to define one or several land. A land is a set of tileset.  
You can view and use the [TileBank](https://web.archive.org/web/20060510191117/http://www.nevrax.org/tikiwiki/tiki-index.php?page=TileBank) from Snowballs at: [Snowballs TileBank](https://web.archive.org/web/20060510191117/http://www.nevrax.org/tiki-download_file.php?fileId=5)  
  
When you open it using tile\_edit, remember the following:  

* Don't forget to change the absolute path of the bank in tile\_edit. Or you will not be able to see the texture in the tool.
* If prompted with the question: "What the tile set's children are for ?" The answer is: nothing, it is obsolete.  
For more information on using the Tile Edit tool, see: [CreatingATileBank](https://web.archive.org/web/20060510191117/http://www.nevrax.org/tikiwiki/tiki-index.php?page=CreatingATileBank)  
For more information on the structure of a tile bank, see: [TileBank](https://web.archive.org/web/20060510191117/http://www.nevrax.org/tikiwiki/tiki-index.php?page=TileBank)  
  

### Step Three: Create Zone Geometry  
Now we have to build some geometry for our landscape.  
  
[NeL](https://web.archive.org/web/20060510191117/http://www.nevrax.org/tikiwiki/tiki-index.php?page=NeL) landscape is based on bezier quad patches. Bezier patches are more flexable than a height field and do things like make creases, concave elevations, holes and more.  
Bezier patches are edited in 3dsmax using Edit Patch.  
  
Landscapes in [NeL](https://web.archive.org/web/20060510191117/http://www.nevrax.org/tikiwiki/tiki-index.php?page=NeL) are divided into zones. A zone is an area of 160x160 meters. Each zone is a patch mesh in 3dsmax.  
The vertices at the boundary of the zones must be snapped to the bordering zone. They will be welded in the post process.  
  
Zone naming is important. In [NeL](https://web.archive.org/web/20060510191117/http://www.nevrax.org/tikiwiki/tiki-index.php?page=NeL) it's an automatic way for the landscape system to find the file with the zone data but it also determines the in-game location of the patch.  
The zone name is formatted like: _3\_aa.zone_ The name is composed of a numeric coordiante (NUM = 3) and a alphabetical one (ALPHA = aa = 0). These translate into the coordinates  
of the zone in-game. The upper left corner of the zone coordinate is:  

* X = 160 \* ALPHA
* Y = 160 \* - NUM  
For examples, in snowball there is a zone called _4\_ac.zone_, this means that its upper left coordinates are _320, -480_  
  

### Step Four: Paint Zones With [TileBank](https://web.archive.org/web/20060510191117/http://www.nevrax.org/tikiwiki/tiki-index.php?page=TileBank)  

### Notes About Performance  

## Part Two: Offline In-Game Compilation