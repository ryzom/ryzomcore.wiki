---
title: Set Bot HP Scale by Alias
description: 
published: true
date: 2023-03-14T14:50:52.970Z
tags: 
editor: markdown
dateCreated: 2023-03-14T03:34:09.707Z
---

# setBotHPScaleByAlias

The `setBotHPScaleByAlias` function is used to set the HP scale of a specific bot in the current group based on its alias.

## Syntax

```c
()setBotHPScaleByAlias(coef: f, alias: s); // setBotHPScaleByAlias_fs_
```

## Arguments

* **coef** *(float)*: The percentage of its max HP that the bot will have.
* **alias** *(string)*: The alias of the bot.

## Example

```c
()setBotHPScaleByAlias(0.5, '(A:1000:10560)');
```

This code sets the HP scale of the bot with the alias `(A:1000:10560)` to 50%\.

## Notes

This function is similar to the [`setHpScale`](./set_hp_scale) function, but it only affects a specific bot within the group based on its alias.

To use this function, the bot must already be spawned in the game.