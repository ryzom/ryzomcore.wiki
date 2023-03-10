---
title: Adding NPCs and mobs
description: 
published: true
date: 2023-03-10T16:10:02.366Z
tags: 
editor: markdown
dateCreated: 2023-03-10T15:51:38.956Z
---

# Tool

Run \_r_check.bat
Run cmd_tools.bat
From there type `world_editor.exe` and hit enter to launch

# Project Organization

Open for example leveldesign/continents/fyros_newbie.worldedit
This has primitives under leveldesign/primitives/fyros/nland/\*.primitive
Primitives are like different layers of AI and missions and so on
For nland there's
- **botobject_fyros_nland.primitive**: Bot objects are just static decorations that are placed by the leveldesigner. These are things like crates, towers, and decorative Mektoub Packers. Generally these don't move, but the idea is that these could be made to appear as needed at runtime, based on leveldesign needs.
- **deposit_fyros_nland.primitive**
- **staticfauna_fyros_nland.primitive**
- **task_fyros_nland.primitive**
- **urban_fyros_nland.primitive**

# Placing bot objects

Add the botobject primitive to the worldedit continent.
Inside you add an **npc_manager** object, you can name it like `bot_object_placename`.
Within the npc_manager, add an **npc_zone**, name it for example `bot_object_crates`, leave the settings to default.
Inside that, add an **npc_group**, again leave all settings default.
Then in the npc_group, add an **npc_bot**, enable **is_stuck** and set the **sheet_client** `to object_3_crate` for example.
Click it in the tree, it'll be highlighted somewhere in the map. Drag it to where you like.

Use shortkeys "O" to see collisions in the landscape, and "D" to see more detail of the bot objects like direction. You can use the **Turn** *(F7)* (not Rotate) tool to turn around the bot object in another direction.

If the **primitive** is new, you'll need to register and identifier under **leveldesign/primitives/file_index.cfg**, and add it to load on the map in **leveldesign/primitives/primitives.cfg**.