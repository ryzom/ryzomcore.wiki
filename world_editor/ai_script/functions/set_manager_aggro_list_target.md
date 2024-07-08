---
title: Set Manager Aggro List Target
description: 
published: true
date: 2023-03-16T23:10:58.822Z
tags: 
editor: markdown
dateCreated: 2023-03-16T22:28:38.478Z
---

# setManagerAggroListTarget

The **setManagerAggroListTarget** native AI script function is used to maximize the aggro of a target of one bot to one or more bots in the same NPC manager as the current NPC group. The target player entity ID must be in the aggro list of the bot, and it can be obtained using the [`getRandomPlayerAggroListTarget`](./get_random_player_aggro_list_target) function for example.

A player entity ID is used to identify the player. If the entity ID is not in the aggro list, a warning message is displayed in the log. If the entity ID is an empty string, no message is displayed.

A string is used to select groups of the manager (group names must contain this string).

## Syntax

```c
()setManagerAggroListTarget(playerEidAsString: s, nameElement: s) // setManagerAggroListTarget_ss_
```

## Arguments

* **playerEidAsString** *(string)*: The Entity ID (as a string) of the player that will be attacked by the bot groups.
* **nameElement** *(string)*: The element of the name of all groups of interest. Groups with names containing this string will attack the player.

## Examples

```c
($playerId)getRandomPlayerAggroListTarget(0);
()setManagerAggroListTarget(0, $playerId, "group_bandit_"); // All groups that have names like "group_bandit_*" will attack the player
```

This example code gets the entity ID of a random player from the aggro list of the bot at index 0 in the current group, and then sets the player as the aggro target for all groups in the same NPC manager as the current NPC group with names containing "group\_bandit\_".

## Notes

A bot index is used to identify the bot. If there is only one spawned bot in a group, then the index value is 0\. If the bot index of a specific bot is needed, the [`getBotIndexByName`](./get_bot_index_by_name) function can be used. The [`getBotCount`](./get_bot_count) function can be used to determine the number of bots in a group. The [`isGroupAlived`](./is_group_alived) or [`isBotAlived`](./is_bot_alived) functions can be used to verify if the bot index is valid.

If no bot is identified by the bot index (or if the bot is not spawned), the function displays a warning message.

The [`getRandomPlayerAggroListTarget`](./get_random_player_aggro_list_target) function can be used to get a random player entity ID from the aggro list of a bot.

This function sets the aggro target for some groups managed by the bot. If you want to set the aggro target for a specific bot, use the [`setAggroListTarget`](./set_aggro_list_target) function instead.