---
title: Creating particle systems using Object Viewer
description: 
published: true
date: 2023-03-16T23:01:43.174Z
tags: 
editor: markdown
dateCreated: 2022-03-12T06:40:30.357Z
---

## Playing with Particle Systems

* Launch the [ObjectViewer](../nel/ObjectViewer)
* Open the particules window in the menu "Window" -\> "Particle"
* Load a particle system right clicking on the "PS" tree and Select "Load"
  ![ov_3.png](/nel/3d/particle_system/ov_3.png)
* Select the particule system snow.ps in the shapes/ directory.
* You can press the "Play" button to start the particle system.

In this example, the particle system's setup like this:

![ov_4.png](/nel/3d/particle_system/ov_4.png)

The system uses an Emitter, a Particle and multiple Forces.

_snow.ps_ has a rectangular emitter to emit particle on top of the camera called EmitSnow. This emitter emits PartSnow particles. PartSnow is a basic particle that display a look-at texture. There's two forces that affect the particle system. The first is a Brownian Force to generate a random force that simulates the wind and a Directional Force that simulates gravity.

The resulting is a basic snow effect.

![ov_5.png](/nel/3d/particle_system/ov_5.png)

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

![force.jpg](/nel/3d/particle_system/force.jpg)

## Files the engine refuses

A particle system file is checked as it is read. A file that fails a check is not used: the load stops with a warning (`ASSET ERROR`) that names the file and what is wrong, and the editors show the message and keep the system that was loaded before. The checks concern damaged files; the particle editors do not write a file that fails one.

- The time threshold of the accurate integration is at least 0.0001 s, the lower bound of the editors' field. Whatever the threshold, one step of a system makes at most 4,096 integration passes.
- A constant emission count is at most 65,535, the upper bound of the editors' field.
- What an emitter, a force, a zone, a light, a sound or a particle keeps for each particle holds the particles of its located, and an attribute memory has the attribute maker of its values.
- The global color of a system is not made by an attribute maker with memory.

Copy and Paste of a located keeps its extern ids (a pasted emitter is found by its trigger) and its parametric motion. A merge that cannot be done (a system that must end, because it bypasses the limit of its integration steps, would take particles that last forever) is refused and leaves the edited system exactly as it was. For tool authors: `CPSLocated::unbind` takes the extern id of the unbound object out of its system, as detaching a located does.

Animation files are checked the same way: a damaged `.anim`, skeleton weight or animation set file is said with an `ASSET ERROR` warning and not added. The client says such an animation is refused, once, and does not read the file again in that run.

## Some samples

You will find some examples (.max and .shape) of material here: https://web.archive.org/web/20050428012503/http://hulud.planet-d.net/?item=19&lang=en

## Particle Effects Screenshots
![image071.jpg](/nel/3d/particle_system/image071.jpg) ![image073.jpg](/nel/3d/particle_system/image073.jpg)
### Rain Effects
![image075.jpg](/nel/3d/particle_system/image075.jpg) ![image077.jpg](/nel/3d/particle_system/image077.jpg)
### Ribbon Effect
![image079.jpg](/nel/3d/particle_system/image079.jpg)
### Fountain Effect 
![image081.jpg](/nel/3d/particle_system/image081.jpg)
### Smoke Effect
![image083.jpg](/nel/3d/particle_system/image083.jpg)
### Shockwave Effect
![image085.jpg](/nel/3d/particle_system/image085.jpg)
### Fountain Effect \#2
![image087.jpg](/nel/3d/particle_system/image087.jpg)
### Particle System with 3D Meshes 
![image089.jpg](/nel/3d/particle_system/image089.jpg) ![image091.jpg](/nel/3d/particle_system/image091.jpg)
![image093.jpg](/nel/3d/particle_system/image093.jpg) ![image095.jpg](/nel/3d/particle_system/image095.jpg) ![image097.jpg](/nel/3d/particle_system/image097.jpg) ![image099.jpg](/nel/3d/particle_system/image099.jpg)