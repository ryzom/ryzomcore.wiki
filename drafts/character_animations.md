---
title: Character Animations
description: 
published: true
date: 2022-03-10T20:19:36.222Z
tags: 
editor: markdown
dateCreated: 2022-03-10T20:19:21.033Z
---

## unreal engine style character animation?

Added by [jay](https://web.archive.org/web/20090419014208/http://dev.ryzom.com/account/show/139) [4 months](https://web.archive.org/web/20090419014208/http://dev.ryzom.com/projects/nel/activity?from=2008-12-09) ago

Hello all,  
I'm interested in trying a project with NEL. I got interested and played with OGRE for a while but found there were too many features I wanted missing. It would have required me to almost rewrite it so I gave up.

While learning to animate faces using bones I stumbled on the unreal engine specifications for character animation. Has anyone used them? Are they usable in NEL?

[http://udn.epicgames.com/Two/SkeletalSetup.html#Preparing%20a%20Character%20for%20use%20with%20the%20Unreal%20Skeletal%20Animation%20System](https://web.archive.org/web/20090419014208/http://udn.epicgames.com/Two/SkeletalSetup.html#Preparing%20a%20Character%20for%20use%20with%20the%20Unreal%20Skeletal%20Animation%20System)

Thanks!

### Replies

#### RE: unreal engine style character animation? - Added by [kaetemi](https://web.archive.org/web/20090419014208/http://dev.ryzom.com/account/show/6) [4 months](https://web.archive.org/web/20090419014208/http://dev.ryzom.com/projects/nel/activity?from=2008-12-09) ago

I've quickly taken a look at that document.  
It shouldn't be a problem for nel to handle those specifications. It's pretty much basic bones and a skin.

You just need to make sure that you're following a few basic rules.  
A skeleton must have one and only one root bone (which could logically be placed at 0,0 with no rotation). You can use bones, but also viewport renderable splines or meshes can be used as bones if you want to, bones are pretty much just a visualisation of their transformation (position, rotation and scale).  
You'll also need to set the bone controllers to TCB Rotation or Linear Rotation, TCB Position or Linear Position and TCB Scale or Linear Scale. Bezier curves are exported as far as I know, but not yet implemented in the NeL animation system.  
For skinning, you can choose between the Physique or Skin modifier, they can both be exported. The Skin modifier is generally easier to use (it doesn't have any special unsupported features) than the Physique modifier.

#### RE: unreal engine style character animation? - Added by [jay](https://web.archive.org/web/20090419014208/http://dev.ryzom.com/account/show/139) [4 months](https://web.archive.org/web/20090419014208/http://dev.ryzom.com/projects/nel/activity?from=2008-12-09) ago

Thanks for the double check and the tips.  
Glad to hear skin is supported. I've never had good luck using physique.  
The more I look at NEL the better it looks :)