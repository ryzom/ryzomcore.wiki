---
title: Is Group Alived
description: 
published: true
date: 2023-03-13T04:00:41.845Z
tags: 
editor: markdown
dateCreated: 2023-03-13T04:00:38.502Z
---

# isGroupAlived

The **isGroupAlived** native AI script function is used to test if at least one member of the current group is alive.

## Syntax

```c
(isAlive: f)isGroupAlived() // isGroupAlived__f
```

## Return Value

* **isAlive** *(float)*: Returns 1.0f if at least one member of the group is alive, 0.0f otherwise.

## Example

```c
(isAlive)isGroupAlived();
if (isAlive == 1.0f) {
    // There is at least one member of the group alive
} 
```

This example code uses isGroupAlived to check if there is at least one member of the current group alive.