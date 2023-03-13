---
title: Set Global NeL Variable
description: 
published: true
date: 2023-03-13T00:58:13.177Z
tags: 
editor: markdown
dateCreated: 2023-03-13T00:58:10.181Z
---

# setGlobalNelVar

The **setGlobalNelVar** native AI script function sets the content of a NeL Variable in the global scope. The variable is created if it doesn't exist.

## Syntax

```c
()setGlobalNelVar(varId: s, value: f) // setGlobalNelVar_sf_
()setGlobalNelVar(varId: s, value: s) // setGlobalNelVar_ss_
```

## Arguments

* **varId** *(string)*: The name of the variable to set.
* **value** *(float or string)*: The value to set.

## Example

```c
()setGlobalNelVar("BotCount", 32);
```

This example code sets the "BotCount" NeL Variable to 32 in the global scope.

```c
()setGlobalNelVar("BotFamily", "the_killers");
```

This example code sets the "BotFamily" NeL Variable to "the\_killers" in the global scope.