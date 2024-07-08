---
title: Set NeL Variable
description: 
published: true
date: 2023-03-16T23:11:10.777Z
tags: 
editor: markdown
dateCreated: 2023-03-16T22:28:53.762Z
---

# setNelVar

The **setNelVar** native AI script function sets the content of a NeL Variable. If the variable does not exist, it will be created.

## Syntax

```c
()setNelVar(varId: s, value: f)
()setNelVar(varId: s, value: s)
```

## Arguments

* **varId** *(string)*: The name of the variable to set.
* **value** *(float or string)*: The value to set the variable to.

## Return value

This function does not return a value.

## Example

```c
()setNelVar("BotCount", 32);
()setNelVar("BotFamily", "the_killers");
```

These examples set the value of the NeL variables "BotCount" and "BotFamily", respectively.