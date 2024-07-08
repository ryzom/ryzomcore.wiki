---
title: Get Current Player EId
description: 
published: true
date: 2023-03-16T23:07:08.999Z
tags: 
editor: markdown
dateCreated: 2023-03-16T22:23:44.266Z
---

# getCurrentPlayerEid

The **getCurrentPlayerEid** native AI script function gets the entity id of the player that is clicking on a bot.

> This function is only valid when called from a `player_target_npc` event.
{.is-warning}


## Syntax

```c
(EntityId: s)getCurrentPlayerEid() // getCurrentPlayerEid__s
```

## Return value

* **EntityId** *(string)*: The entity id as a string of the player clicking on a bot.

## Example

```c
($playerEid)getCurrentPlayerEid();
(index)getBotIndexByName("toto");
(distance)getPlayerDistance(index, $playerEid);

phrasePushString("player", $playerEid);
phrasePushValue("integer", distance);
phraseEndNpcMsg(index, "say", "MSG_BOT_B_SAYS_THE_PLAYER_P_IS_AT_DISTANCE_D");
```

This example code gets the entity id of the player clicking on the bot, gets the index of the bot named "toto", gets the distance between the bot and the player, and then displays a message to the bot saying "The player with entity id `playerEid` is at a distance of `distance`."

# See also

* [`getCurrentSpeakerEid`](./get_current_speaker_eid): Gets the EntityId of the bot at which the player is clicking at.
* [`isPlayerAlived`](./is_player_alived): Check if a player is alive based on their entity ID.
* [`getPlayerStat`](./get_player_state): Retrieve a specific player stat given a player EntityId and the stat name.
* [`getPlayerDistance`](./get_player_distance): Calculate the distance between a player and a bot in meters.
* [`queryEgs`](./query_egs): Sends a query message to EGS to get information about a player, triggering a user event in response.
* [`getEventParam`](./get_event_param): Retrieves the content of a parameter received by an EGS ai_event message.