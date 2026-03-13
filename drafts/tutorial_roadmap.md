---
title: Tutorial Roadmap
description: Planned tutorials and their status
published: true
date: 2026-03-14T00:00:00.000Z
tags:
editor: markdown
dateCreated: 2026-03-14T00:00:00.000Z
---

Tracking the status of NeL tutorials. Completed tutorials are linked from [the tutorials index](/nel/tutorials).

# Phase 1: Foundations - DONE

1. [Compile NeL](/nel/compile_windows) (Windows / Linux)
2. [Set up a new personal project](/nel/new_project)
3. [Write a main game loop](/nel/main_game_loop)
4. [Create a Hello World application](/nel/hello_world)

# Phase 2: 3D Rendering - DONE

5. [Draw 3D primitives and control the camera](/nel/spinning_cube) - CQuadColor, drawQuad, materials, frustum, view matrix, delta time, keyboard input
6. [Textures and alpha blending](/nel/textures_blending) - createTextureFile, createTextureMem, CQuadColorUV, alpha blending, CPath
7. [Loading and rendering 3D shapes](/nel/scene_shapes) - UScene, createInstance, UCamera lookAt, ULight directional, UTransformable positioning
8. [Scene lighting](/nel/scene_lighting) - Scene sun, UPointLight, attenuation, animated lights
9. [Playing animations](/nel/animation_playback) - UAnimationSet, USkeleton, bindSkin, UPlayListManager, UPlayList, crossfade blending
10. [Particle systems](/nel/particle_systems_tutorial) - Loading .ps files, start/stop, UParticleSystemInstance, stickObject

# Phase 3: Game Infrastructure - TODO

11. **Config files and search paths** - CConfigFile load/getVar/callbacks, CPath::addSearchPath/remapExtension. Make previous tutorials data-driven with a .cfg file.
12. **Georges data sheets** - Create .typ, .dfn, and form files. UFormLoader, getValueByName. Define a simple creature stats sheet and load it.
13. **Serialization** - IStream::serial, CIFile/COFile, save/load game state. Versioning with serialVersion.
14. **Console commands** - NLMISC_COMMAND macro, ICommand::execute. Add runtime debug commands to the game.

# Phase 4: Networking - TODO

15. **Client/server chat** - CCallbackClient, CCallbackServer, CMessage, TCallbackItem array. Two-program chat app based on the nel/samples/net/chat sample.
16. **Creating a service** - IService, NLNET_SERVICE_MAIN, naming service, TUnifiedCallbackItem. Ping/pong service.
17. **Networked game prototype** - Combine UScene + networking. Multiple players moving in a shared scene with position sync.

# Phase 5: Sound - TODO

18. **Playing sounds** - UAudioMixer init, load sample banks from .sound_packed sheets, create USource, position in 3D.
19. **Music and ambient sound** - Background music playback, environment sounds, group controllers for volume.

# Phase 6: Collision & Movement - TODO

20. **PACS basics** - Create UMoveContainer, add primitives (cylinders, boxes), move and collide. Character on a flat surface.
21. **Landscape collision** - Load .rbank/.gr files, UGlobalRetriever, snap entities to terrain height.

# Phase 7: World Building (advanced) - TODO

22. **Landscape rendering** - Load .zonel files, tile banks (.smallbank/.farbank), display NeL landscape patches.
23. **Clusters and portals** - Indoor scenes with UInstanceGroup, portal-based culling.
24. **Ligo bricks** - Landscape composition from reusable 160m blocks using World Editor.

# Notes

- Each tutorial builds on the previous one and introduces one or two new concepts
- All API usage must be validated against the actual NeL header files and working sample code
- Complete compilable source code is included at the end of each tutorial
- Data files needed for each tutorial should be noted (font files, shapes, animations, etc.)
- The snowballs2 sample, shape_viewer sample, and planar_reflection sample serve as reference implementations
