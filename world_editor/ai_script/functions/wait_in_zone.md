---
title: Wait in Zone
description: Make a group wander in a specified zone
published: true
date: 2026-03-14T00:00:00.000Z
tags:
editor: markdown
dateCreated: 2023-03-16T22:31:23.864Z
---

# waitInZone

The **waitInZone** native AI script function makes the group wander in the specified zone. This is useful to prevent the group from looping a previous movement profile.

## Syntax

```c
()waitInZone(zone: s)
```

## Arguments

* **zone** *(string)*: The full alias name of an `npc_zone` primitive node defined in World Editor.

## Zone Names

Zone names are the **full alias names** of `npc_zone` nodes from the World Editor primitive tree. These are the same zones that serve as behavioral states for NPC groups. The full name typically follows the primitive hierarchy, e.g. `continent:manager:zone_name`.

In practice, you should **not hardcode zone names**. Instead, obtain them dynamically from the zone lookup functions:

- [getZoneWithFlags](/world_editor/ai_script/functions/get_zone_with_flags) — find a zone matching specific flags
- [getNearestZoneWithFlags](/world_editor/ai_script/functions/get_nearest_zone_with_flags) — find the nearest matching zone to a position
- [getNeighbourZoneWithFlags](/world_editor/ai_script/functions/get_neighbour_zone_with_flags) — find a matching zone in neighbouring cells

These functions return zone name strings that can be passed directly to `waitInZone`.

## Example

```c
// Find a zone with "rest" flag and wander there
($zone)getZoneWithFlags("food", "start", "");
if ($zone != "")
{
    ()waitInZone($zone);
}
```

## See also

* [moveToZone](/world_editor/ai_script/functions/move_to_zone) — Move the group from one zone to another
* [wander](/world_editor/ai_script/functions/wander) — Wander in the current state's zone
* [stopMoving](/world_editor/ai_script/functions/stop_moving) — Stop all movement
* [startMoving](/world_editor/ai_script/functions/start_moving) — Move to a specific position
* [getZoneWithFlags](/world_editor/ai_script/functions/get_zone_with_flags) — Look up zones by flags

**Source:** `ryzom/server/src/ai_service/nf_grp_npc.cpp` (waitInZone_s_)
