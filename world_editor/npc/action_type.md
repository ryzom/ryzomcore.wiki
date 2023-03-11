---
title: Action Type
description: 
published: true
date: 2023-03-11T16:28:02.412Z
tags: 
editor: markdown
dateCreated: 2023-03-11T13:46:55.145Z
---

# List of action types

## Action Flow

| Type | Name | Description |
| --- | --- | --- |
| begin\_state | [Begin State](/world_editor/npc/action_type/begin_state) |  Switch to another state |
| code | [Code](/world_editor/npc/action_type/code) | Execute a block of AI script code |
| condition\_if | [Condition If](/world_editor/npc/action_type/condition_if) | Performs a conditional test on group variables and executes a sub-action if the condition is met |
| condition\_if\_else | [Condition If Else](/world_editor/npc/action_type/condition_if_else) | Performs a conditional test on a group variable and executes one of two sub-actions |
| modify\_variable | [Modify Variable](/world_editor/npc/action_type/modify_variable) | Modify a variable in a group by performing arithmetic operations with other variables or constants |
| multi\_actions | [Multi Actions](/world_editor/npc/action_type/multi_actions) | Execute all child actions in sequence |
| null\_action | [Null Action](/world_editor/npc/action_type/null_action) | Does nothing, useful in combination with **random\_select** to create actions that are not always executed |
    
## Behavioural Actions

| Type | Name | Description |
| --- | --- | --- |
| despawn | [Despawn](/world_editor/npc/action_type/despawn) | Despawn the bots of a specified group, either as soon as they are within visibility of a player, or immediately |
| emot | [Emote](/world_editor/npc/action_type/emot) | Plays an emote on either all bots or specified bots within a group *(NOTE: "emot", not "emote")* |

## General Purpose
## Ryzom Gameplay

| Type | Name | Description |
| --- | --- | --- |
| outpost\_giver\_ready | [Outpost Giver Ready](/world_editor/npc/action_type/outpost_giver_ready) | Inform the outpost that one of the outpost mission giver groups is ready to spawn *(Deprecated)* |
| outpost_send_squad_status | [Outpost Send Squad Status](/world_editor/npc/action_type/outpost_send_squad_status) | Manager must be COutpost, otherwise idk |
| outpost_report_squad_leader_death | [Outpost Report Squad Leader Death](/world_editor/npc/action_type/outpost_report_squad_leader_death) | --- |
| outpost_report_squad_death | [Outpost Report Squad Death](/world_editor/npc/action_type/outpost_report_squad_death) | --- |

# Organizing
  * [Punctual State](/world_editor/npc/action_type/punctual_state) (**punctual\_state**): Execute a punctual state action
  * [Punctual State End](/world_editor/npc/action_type/punctual_state_end) (**punctual\_state\_end**): End a punctual state
  * [Random Select](/world_editor/npc/action_type/random_select) (**random\_select**): Execute one of several actions at random
  * [Random Select State](/world_editor/npc/action_type/random_select_state) (**random\_select\_state**): Switch to a random state
  * [NPC Say](/world_editor/npc/action_type/npc_say): A say action where it is possible to specify which npc is talking (check ring doc)
  * [Say](/world_editor/npc/action_type/say) (**say**): Make the NPC say something
  * [Facing](/world_editor/npc/action_type/facing) (**facing**): One NPC faces another (check ring doc)
  * [Send Message](/world_editor/npc/action_type/send_message) (**send\_message**): Send a message to the AI
  * [Set Fauna Activity](/world_editor/npc/action_type/set_fauna_activity) (**set\_fauna\_activity**): Set the NPC's fauna activity
  * [Set Flags on Dyn Zones](/world_editor/npc/action_type/set_flags_on_dyn_zones) (**set\_flags\_on\_dyn\_zones**): Set flags on dynamic zones
  * [Set State Timeout](/world_editor/npc/action_type/set_state_timeout) (**set\_state\_timeout**): Set a timeout for the current state
  * [Set Timer T0-3](/world_editor/npc/action_type/set_timer_t0_3) (**set\_timer\_t0**, **set\_timer\_t1**, **set\_timer\_t2**, **set\_timer\_t3**): Set timer T0-3
  * [Sit Down](/world_editor/npc/action_type/sit_down) (**sit\_down**): Make the NPC sit down
  * [Spawn](/world_editor/npc/action_type/spawn) (**spawn**): Spawns a new NPC.
  * [Spawn Dyn Group](/world_editor/npc/action_type/spawn_dyn_group) (**spawn_dyn_group**): Spawn dyn group (check ring doc or outpost)
  * [Stand Up](/world_editor/npc/action_type/stand_up) (**stand\_up**): Makes the NPC stand up.
  * [Trigger Event 0-9](/world_editor/npc/action_type/trigger_event_0_9) (**trigger\_event\_0**, **trigger\_event\_1**, **trigger\_event\_2**, **trigger\_event\_3**, **trigger\_event\_4**, **trigger\_event\_5**, **trigger\_event\_6**, **trigger\_event\_7**, **trigger\_event\_8**, **trigger\_event\_9**): Triggers a custom event. <!-- TODO: Note which one Ring uses -->

# See also
* [NPC Event Handler Action](/world_editor/class_doc/npc_event_handler_action)