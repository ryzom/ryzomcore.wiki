---
title: Particle Systems
description: 
published: true
date: 2022-03-06T22:01:53.199Z
tags: 
editor: markdown
dateCreated: 2022-03-06T22:01:53.199Z
---

## Playing with Particle Systems

* Launch the [ObjectViewer](../nel/ObjectViewer)
* Open the particules window in the menu "Window" -\> "Particle"
* Load a particle system right clicking on the "PS" tree and Select "Load"
> **missing image http://www.opennel.org/confluence/download/attachments/196671/ov_3.png**
{.is-danger}
* Select the particule system snow.ps in the shapes/ directory.
* You can press the "Play" button to start the particle system.

> **missing imagehttp://www.opennel.org/confluence/download/attachments/196671/ov\_4.png**
{.is-danger}

_snow.ps_ has a rectangular emitter to emit particle on top of the camera called EmitSnow. This emitter emits PartSnow particles. PartSnow is a basic particle that display a look-at texture. There's two forces that affect the particle system. The first is a Brownian Force to generate a random force that simulates the wind and a Directional Force that simulates gravity.

The resulting is a basic snow effect.

> **missing imagehttp://www.opennel.org/confluence/download/attachments/196671/ov\_5.png**
{.is-danger}

Common Problems

### Particles Not Affected When Out of Frustrum 

Particle systems aren't instantiated until they become visible. To force instantiation you can call UParticlesystem::forceInstanciate() just after 'createInstance' in your game code.

Simulation of particle trajectories is done in an incremental way so if the frame-rate is too choppy the particle effects may slow down, that is if elapsed time is over the duration, which is specified in the Particle Systems main editor page. For unimportant effects this is acceptable but for effects related to game-play you can force real-time animation by choosing "Spell FX" as a preset.

* Spell FX
  * Real-time
  * Animates even when not visible
  * For game-play related effects.
* Environment FX
  * May slow down if the frame-rate is low or choppy.
  * Does not animate if not visible.
  * For decoration effects and other unimportant effects.

### Forces Behave Relative to Camera

Forces should be tagged to be in "world" coordinate system, as shown in the screenshot below. Possibly the emitted particles should be tagged to be in world too, especially if the effect is moving, so they remain at their spawn position in the world (if there's no gravity) and the effect thus leaves a trail.

> **missing image http://www.opennel.org/confluence/download/attachments/196671/force.jpg**
{.is-danger}

Some samples

You will find some examples (.max and .shape) of material here: https://web.archive.org/web/20050428012503/http://hulud.planet-d.net/?item=19&lang=en

## Screenshots

## Particle Effects Screenshots  
([view as slideshow](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots))

[](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=1&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) [](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=2&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) [](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=3&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) [](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=4&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) 

Ribbon Effect Fountain Effect \#2 

[](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=5&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) [](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=6&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) [](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=7&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) [](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=8&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) 

Shockwave Effect Smoke Effect

[](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=9&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) [](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=10&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) [](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=11&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) [](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=12&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) 

Rain Effects 

[](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=13&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) [](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=14&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) [](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=15&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) [](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=16&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) 

Fountain Effect 

[](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=17&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) [](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=18&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) [](https://web.archive.org/web/20080905202831/http://www.opennel.org/confluence/plugins/advanced/gallery-slideshow.action?imageNumber=19&pageId=196671&decorator=popup&galleryTitle=Particle+Effects+Screenshots) 

Particle System with 3D Meshes 
