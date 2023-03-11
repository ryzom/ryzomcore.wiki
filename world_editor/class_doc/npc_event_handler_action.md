---
title: NPC Event Handler Action
description: 
published: true
date: 2023-03-11T16:16:31.868Z
tags: 
editor: markdown
dateCreated: 2023-03-11T13:59:37.577Z
---

# npc\_event\_handler\_action

## Properties

* **name**: Name of the action. By default, the same name as the action is used.
* **action**: One of the following actions:
  * *Action Flow*:
    * [Begin State](/world_editor/npc/action_type/begin_state) (**begin\_state**): Switch to another state
    * [Code](/world_editor/npc/action_type/code) (**code**): Execute a block of AI script code
    * [Condition If](/world_editor/npc/action_type/condition_if) (**condition\_if**): Performs a conditional test on group variables and executes a sub-action if the condition is met
    * [Condition If Else](/world_editor/npc/action_type/condition_if_else) (**condition\_if\_else**): Performs a conditional test on a group variable and executes one of two sub-actions
    * [Modify Variable](/world_editor/npc/action_type/modify_variable) (**modify\_variable**): Modify a variable in a group by performing arithmetic operations with other variables or constants
    * [Multi Actions](/world_editor/npc/action_type/multi_actions) (**multi\_actions**): Execute all child actions in sequence
    * [Null Action](/world_editor/npc/action_type/null_action) (**null\_action**): Does nothing, useful in combination with **random\_select** to create actions that are not always executed
  * *Behavioural Actions*:
    * [Despawn](/world_editor/npc/action_type/despawn) (**despawn**): Despawn the bots of a specified group, either as soon as they are within visibility of a player, or immediately
    * [Emote](/world_editor/npc/action_type/emot) (**emot**): Plays an emote on either all bots or specified bots within a group
  * *General Purpose*:
  * *Ryzom Gameplay*:
    * ~~[Outpost Giver Ready](/world_editor/npc/action_type/outpost_giver_ready) (**outpost\_giver\_ready**): Inform the outpost that one of the outpost mission giver groups is ready to spawn~~ *(Deprecated)*
    * [Outpost Send Squad Status](/world_editor/npc/action_type/outpost_send_squad_status) (**outpost_send_squad_status**): Manager must be COutpost, otherwise idk
    * [Outpost Report Squad Leader Death](/world_editor/npc/action_type/outpost_report_squad_leader_death) (**outpost_report_squad_leader_death**)
    * [Outpost Report Squad Death](/world_editor/npc/action_type/outpost_report_squad_death) (**outpost_report_squad_death**)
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
* **parameters**: Depends on the action. Click on "View" in the World Editor context menu to learn more.
* **weight**: Affects the order in which actions within the same event are executed. (Does not work for **random_select**.)