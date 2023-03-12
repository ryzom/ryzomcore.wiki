---
title: Trigger Event 0-9
description: 
published: true
date: 2023-03-12T00:55:18.850Z
tags: 
editor: markdown
dateCreated: 2023-03-12T00:55:18.850Z
---

# trigger_event_0
The **trigger_event_0** to **trigger_event_9** actions trigger a **user_event_0** to **user_event_9** event handler for one or more other NPC groups that are specified.

This is useful to let one NPC trigger another NPC's behaviours. The user events can also be triggered from EGS by missions.

## Parameter Syntax
```
<group name>
[<group name>]
[...]
```

## Parameters
* <**group name**>: The name of the NPC group to trigger the event handler for. Multiple group names can be specified as separate parameter lines.