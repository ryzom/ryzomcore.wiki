---
title: Get Player Distance
description: 
published: true
date: 2023-03-16T23:07:41.907Z
tags: 
editor: markdown
dateCreated: 2023-03-16T22:24:30.165Z
---

# getPlayerDistance

The **getPlayerDistance** native AI script function calculates the distance between a player and a bot in meters.

## Syntax

```c
(distance: f)getPlayerDistance(PlayerEidAsString: s, BotIndex: f) // getPlayerDistance_fs_f
```

## Arguments

* **PlayerEidAsString** *(string)*: The EntityId of the player, passed as a string.
* **BotIndex** *(float)*: The index of the bot, where 0 refers to the first bot in the current group.

## Return Value

This function returns the distance between the player and the bot in meters, or -1 if there was an error.

## Example

```c
($playerEid)getCurrentPlayerEid(); (index)getBotIndexByName("toto"); (distance)getPlayerDistance($playerEid, index);
```

This example code gets the EntityId of the current player, gets the index of the bot named "toto", and calculates the distance between the player and the bot.