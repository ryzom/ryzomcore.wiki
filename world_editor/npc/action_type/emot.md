---
title: Emote
description: 
published: true
date: 2023-03-11T14:38:22.479Z
tags: 
editor: markdown
dateCreated: 2023-03-11T14:38:22.479Z
---

# emot

This action triggers an emote for one or more bots.

As events and actions are group wide, you can specify the bots that will play the emote.

## Parameters
- **emot_name**: Name of the emote to be played. A list of available emotes can be found in the Georges file **list.emot**.
- \[**bot_name**|**bot_number**\]: *(Optional)* Name or number of the bot(s) to play the emote. If not specified, all bots in the group will play the same emot. If triggered from a **[player_follow_npc](../event_type/player_follow_npc)** or **[player_target_npc](../event_type/player_target_npc)** event, this parameter is ignored, and the followed or targeted bot will be automaticaly selected to play the emot.
- [**...**]: *(Optional)* Additional bot names or numbers to play the emote.