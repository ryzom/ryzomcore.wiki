---
title: Context
description: 
published: true
date: 2023-03-13T02:08:59.408Z
tags: 
editor: markdown
dateCreated: 2023-03-13T02:08:59.408Z
---

# context

The **context** native AI script function returns the script context of the current or specified group. This is useful when one or more additional contexts need to be passed to a function as a variable.

## Syntax

```c
(context: c)context()
```

## Return Value

* **context** *(context)*: The script context of the NPC group.

## Example
    
```c
(@groupContext)context();
```

This example code retrieves the script context of the current group and stores it in a variable.
    
```c
(@groupContext5)npc_group_5.context();
```

This example code retrieves the script context of "npc_group_5" and stores it in a variable.