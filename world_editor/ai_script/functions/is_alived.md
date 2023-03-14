---
title: Is Alived
description: 
published: true
date: 2023-03-14T02:37:57.764Z
tags: 
editor: markdown
dateCreated: 2023-03-14T02:29:15.538Z
---

# isAlived

The isAlived native AI script function is used to test if the current group is spawned or not.

## Syntax

```c
(alive: f)isAlived() // isAlived__f
```

## Return value

* **alive** *(float)*: Returns 1 if the group is spawned and at least one bot is alive, 0 otherwise.

## Examples

```c
(alive)isAlived();
```

This example code checks if the current group is alive and stores the result in the variable `alive`.

## Notes

This function is used to determine if the current group is alive and can be interacted with. If the group is not alive, some functions that depend on a spawned group may not work correctly.

The [`isBotAlived`](https://chat.openai.com/is_bot_alived) function can be used to determine if a specific bot in the group is alive.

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