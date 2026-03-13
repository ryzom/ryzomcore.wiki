---
title: Context
description: Get a group context reference for use as a function parameter
published: true
date: 2026-03-14T00:00:00.000Z
tags:
editor: markdown
dateCreated: 2023-03-16T22:21:42.809Z
---

# context

The **context** native AI script function returns a script context reference (`@` variable) for the current group or a named group. Context references are used to pass group references as parameters to other functions that need to target or notify a specific group.

## Syntax

```c
(context: c)context()
```

## Return Value

* **context** *(context)*: A reference to the group's state instance (`CStateInstance`), stored as a `@` prefixed variable.

## How It Works

A context is simply a pointer to a group's `CStateInstance`. It can be passed to functions like `queryEgs`, `giveReward`, `newNpcChildGroup`, `talkTo`, `receiveMissionItems`, `giveMissionItems`, and others that accept a group context parameter.

## Getting the Current Group's Context

```c
(@myContext)context();
```

## Getting Another Group's Context

Call `context()` on a named group using the dot syntax:

```c
(@otherGroup)npc_group_5.context();
```

This works for any group in the **same AI instance**, even if it's in a different NPC manager. The group is looked up by name across all managers.

## Common Uses

Context references are needed for:

- **Callback targets**: Functions like `queryEgs`, `talkTo`, `receiveMissionItems`, `giveMissionItems`, and `giveReward` trigger user events on the specified group.
- **Dynamic group creation**: `newNpcChildGroup` returns a context for the newly created group.
- **Cross-group communication**: You can call functions on another group's context, e.g. `(@grp)other_group.context(); @grp.my_function();`

## Examples

```c
// Pass current group as callback target for EGS query
(@myGroup)context();
()queryEgs("Hp", $playerEid, @myGroup, 4, "hp_query");
```

```c
// Get context for a group in another manager
(@bossGroup)boss_guards.context();
()giveReward("Reward!", "Rare!", "Full!", "No pts!", @bossGroup);
```

```c
// Spawn a child group and store its context
(@child)newNpcChildGroup("template_scout", "patrol_machine", $zone);
// Can now call functions on the child: @child.my_function();
```

## See also

* [AI Script](/world_editor/ai_script) - The `@` prefix for context variables and the `caller`/`parent` keywords
* [queryEgs](/world_editor/ai_script/functions/query_egs) - Example of a function requiring a context parameter
* [newNpcChildGroup](/world_editor/ai_script/functions/new_npc_child_group) - Returns a context for the new group

**Source:** `ryzom/server/src/ai_service/nf_static.cpp` (context__c), `ryzom/server/src/ai_service/state_instance.cpp` (findContext)
