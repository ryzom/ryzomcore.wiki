---
title: Set Fauna Activity
description: 
published: true
date: 2023-03-11T23:08:49.430Z
tags: 
editor: markdown
dateCreated: 2023-03-11T22:57:39.077Z
---

# set_fauna_activity
The `set_fauna_activity` action toggles the fauna-related activity of all bots in the NPC group or state that the action is run on.

Available modes of fauna activity are **rest** and **food**.

For fauna bots that have specified rest and food zones, the bots will migrate between these.

## Parameter Syntax
```
rest|food
```

## Parameters
* **rest|food**: The mode of fauna activity to toggle. Can be either **rest** or **food**.