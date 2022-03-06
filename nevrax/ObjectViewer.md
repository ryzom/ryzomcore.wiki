---
title: Viewing NeL 3D data
description: 
published: true
date: 2022-03-06T21:30:06.308Z
tags: 
editor: markdown
dateCreated: 2022-03-06T21:30:06.308Z
---

## Introduction  
Object Viewer is the tool used to display NeL shapes, animations, particle systems and other NeL data.  
It is also the tool to make all particle systems and put sounds in the animations.  
In this section, we get some graphic data from SnowBalls game that you can get [here](https://web.archive.org/web/20060522190439/http://www.nevrax.org/tikiwiki/tiki-list_file_gallery.php?galleryId=2).  

## Compiling Object Viewer  
First, be sure that you already compile NeL.  
  
* Open the workspace object\_viewer\_exe.dsw that is in the directory nel\\tools\\3d\\object\_viewer\_exe.
* Select the good project

> **missing image http://www.nevrax.org/tikiwiki/img/wiki_up/ov_1.jpg**
{.is-danger}

* Open Menu "Build" -\> "Set Active Configuration..." and select "object\_viewer\_exe - Win32 ReleaseDebug"
* Menu "Build" -\> "Compile"  

## Launching Object Viewer  
Create a new directory where you want and put these files:  
  

* nel\\tools\\3d\\object\_viewer\_exe\\ReleaseDebug\\object\_viewer.exe
* nel\\lib\\object\_viewer.cfg
* nel\\lib\\object\_viewer\_rd.dll
* nel\\lib\\nel\_drv\_opengl\_win\_rd.dll
* nel\\lib\\nel\_drv\_dsound\_win\_rd.dll
* stlport\_vc645.dll  

## Configuring Object Viewer  
All the configuration variables are available in the file object\_viewer.cfg  
recursive\_search\_pathes contains a set of paths that will be use to find dependencies files (for examples, textures and shapes).  
This is an example of what recursive\_search\_pathes should look like (note that all path are between "" and separated by ,) :  
  
```  
recursive\_search\_pathes = {  
  
"C:\\code\\mtp-target\\Client\\nel\_data",  
"C:\\code\\snowballs2\\client\\data",  
  
}; 
```
  
search\_pathes also contains some path but they are not be recursively parsed. Only the content of the path is added, not inner directories.  
Now you can launch the exectuable, a windows should happen with yellow axis.  
  

## Moving  
<ALT\> + <LEFT MOUSE BUTTON\> + <MOUSE MOVE\> do rotations  
  
<CTRL\> + <LEFT MOUSE BUTTON\> + <MOUSE MOVE\> do translations  
  
<MOUSE WHEEL\> do zooms  
  
<SHIFT\> + <LEFT MOUSE BUTTON\> + <MOUSE UP/DOWN\> do also translations  
  

## Playing with shapes  

* Load a shape using menu "Files" -\> "Open"
* Select for example gnu.shape that is in shapes/ directory then click "Open" button. Another selector will appear to select the skeleton of this mesh. If there's no skeleton, just press "Cancel" button. In our case, select gnu.skel in the anims/ directory.
* Then press "Open" button.  
You should now see the gnu:  

> **missing image http://www.nevrax.org/tikiwiki/img/wiki_up/ov_2.jpg**
{.is-danger}

## Playing with animations  

* Open the animations set window in the menu "Window" -\> "Animation set"
* Click on the "Add anim" button, then select all [.anim](./nel_extensions) in the anims/ directory.
* Select "lancelaboule" tree then click on "Insert" button.
* Click on "Set anim length" button.
* Open the animations window in the menu "Window" -\> "Animation"
* Click on the "Play" button. The gnu should move  

## Playing with particle system  
Read [ParticleSystem](https://web.archive.org/web/20060522190439/http://www.nevrax.org/tikiwiki/tiki-index.php?page=ParticleSystem) page.