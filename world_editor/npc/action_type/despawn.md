---
title: Despawn
description: 
published: true
date: 2023-03-12T01:27:40.932Z
tags: 
editor: markdown
dateCreated: 2023-03-11T14:21:16.089Z
---

# despawn

The **despawn** action despawns the bots of the group. By default, the bots are 'softly' removed, which means they stop respawning if they die but they don't despawn until there is a player in visibility range.

You can add the optional **immediately** parameter to force an immediate despawn, regardless of player distance.

## Parameter Syntax

```
[immediately]
```

## Parameters

* \[**immediately**\]: *(Option)* Forces all creatures to despawn immediately.

# See also

* [Spawn](./spawn): An action that spawns all the bots in an NPC group.
* [Code](./code): An action that executes a block of AI script code. This action can be used to create more complex logic around when and how to despawn NPCs.