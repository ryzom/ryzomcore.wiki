---
title: NPC Event Handler Action
description: 
published: true
date: 2023-03-11T15:40:26.632Z
tags: 
editor: markdown
dateCreated: 2023-03-11T13:59:37.577Z
---

# npc\_event\_handler\_action

## Properties

* **name**: Name of the action. By default, the same name as the action is used.
* **action**: One of the following actions:
  * [Begin State](/world_editor/npc/action_type/begin_state) (**begin\_state**): Switch to another state
  * [Code](/world_editor/npc/action_type/code) (**code**): Execute a block of AI script code
  * [Condition If](/world_editor/npc/action_type/condition_if) (**condition\_if**): Performs a conditional test on group variables and executes a sub-action if the condition is met
  * [Condition If Else](/world_editor/npc/action_type/condition_if_else) (**condition\_if\_else**): Performs a conditional test on a group variable and executes one of two sub-actions
  * [Despawn](/world_editor/npc/action_type/despawn) (**despawn**): Despawn the bots of a specified group, either as soon as they are within visibility of a player, or immediately
  * [Emote](/world_editor/npc/action_type/emot) (**emot**): Plays an emote on either all bots or specified bots within a group
  * [Modify Variable](/world_editor/npc/action_type/modify_variable) (**modify\_variable**): Modify a variable in a group by performing arithmetic operations with other variables or constants
  * [Multi Actions](/world_editor/npc/action_type/multi_actions) (**multi\_actions**): Execute multiple actions in sequence
  * [Null Action](/world_editor/npc/action_type/null_action) (**null\_action**): Do nothing
  * [Outpost Giver Ready](/world_editor/npc/action_type/outpost_giver_ready) (**outpost\_giver\_ready**): Set the NPC as ready to give an outpost
  * [Punctual State](/world_editor/npc/action_type/punctual_state) (**punctual\_state**): Execute a punctual state action
  * [Punctual State End](/world_editor/npc/action_type/punctual_state_end) (**punctual\_state\_end**): End a punctual state
  * [Random Select](/world_editor/npc/action_type/random_select) (**random\_select**): Execute one of several actions at random
  * [Random Select State](/world_editor/npc/action_type/random_select_state) (**random\_select\_state**): Switch to a random state
  * [Say](/world_editor/npc/action_type/say) (**say**): Make the NPC say something
  * [Send Message](/world_editor/npc/action_type/send_message) (**send\_message**): Send a message to the AI
  * [Set Fauna Activity](/world_editor/npc/action_type/set_fauna_activity) (**set\_fauna\_activity**): Set the NPC's fauna activity
  * [Set Flags on Dyn Zones](/world_editor/npc/action_type/set_flags_on_dyn_zones) (**set\_flags\_on\_dyn\_zones**): Set flags on dynamic zones
  * [Set State Timeout](/world_editor/npc/action_type/set_state_timeout) (**set\_state\_timeout**): Set a timeout for the current state
  * [Set Timer T0](/world_editor/npc/action_type/set_timer_t0) (**set\_timer\_t0**): Set timer T0
  * [Set Timer T1](/world_editor/npc/action_type/set_timer_t1) (**set\_timer\_t1**): Set timer T1
  * [Set Timer T2](/world_editor/npc/action_type/set_timer_t2) (**set\_timer\_t2**): Set timer T2
  * [Set Timer T3](/world_editor/npc/action_type/set_timer_t3) (**set\_timer\_t3**): Set timer T3
  * [Sit Down](/world_editor/npc/action_type/sit_down) (**sit\_down**): Make the NPC sit down
  * [Spawn](/world_editor/npc/action_type/spawn) (**spawn**): Spawns a new NPC.
  * [Stand Up](/world_editor/npc/action_type/stand_up) (**stand\_up**): Makes the NPC stand up.
  * [Trigger Event 0](/world_editor/npc/action_type/trigger_event_0) (**trigger\_event\_0**): Triggers a custom event.
  * [Trigger Event 1](/world_editor/npc/action_type/trigger_event_1) (**trigger\_event\_1**): Triggers a custom event.
  * [Trigger Event 2](/world_editor/npc/action_type/trigger_event_2) (**trigger\_event\_2**): Triggers a custom event.
  * [Trigger Event 3](/world_editor/npc/action_type/trigger_event_3) (**trigger\_event\_3**): Triggers a custom event.
  * [Trigger Event 4](/world_editor/npc/action_type/trigger_event_4) (**trigger\_event\_4**): Triggers a custom event.
  * [Trigger Event 5](/world_editor/npc/action_type/trigger_event_5) (**trigger\_event\_5**): Triggers a custom event.
  * [Trigger Event 6](/world_editor/npc/action_type/trigger_event_6) (**trigger\_event\_6**): Triggers a custom event.
  * [Trigger Event 7](/world_editor/npc/action_type/trigger_event_7) (**trigger\_event\_7**): Triggers a custom event.
  * [Trigger Event 8](/world_editor/npc/action_type/trigger_event_8) (**trigger\_event\_8**): Triggers a custom event.
  * [Trigger Event 9](/world_editor/npc/action_type/trigger_event_9) (**trigger\_event\_9**): Triggers a custom event.
* **parameters**: Depends on the action. Click on "View" in the World Editor context menu to learn more.
* **weight**: Affects the order in which actions within the same event are executed. (Does not work for **random_select**.)