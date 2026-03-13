---
title: NPC Logic Action Types
description: List of available action types for controlling the logic, behaviour, and activity of NPCs
published: true
date: 2023-03-16T23:13:20.027Z
tags: 
editor: markdown
dateCreated: 2023-03-16T22:31:39.772Z
---

# Available Action Types

The NPC logic system provides a variety of action types for controlling the behavior of NPCs in Ryzom Core. These actions include logic action flow, behavioral state flow, timers and event triggers, behavioral actions, activity state, general-purpose actions, and special-purpose actions. Each action type is documented with a description of its functionality and usage.

Below are all the available action types in the NPC logic system.

## Logic Action Flow

Basic actions that control the flow of the action logic.

| Action Type | Documentation | Description |
| --- | --- | --- |
| code | [Code](code) | Execute a block of AI script code |
| condition\_if | [Condition If](condition_if) | Performs a conditional test on group variables and executes a sub-action if the condition is met |
| condition\_if\_else | [Condition If Else](condition_if_else) | Performs a conditional test on a group variable and executes one of two sub-actions |
| dynamic\_if | [Dynamic If](dynamic_if) | Evaluates an AI script expression and executes a sub-action based on the result *(not in World Editor dropdown)* |
| modify\_variable | [Modify Variable](modify_variable) | Modify a variable in a group by performing arithmetic operations with other variables or constants |
| multi\_actions | [Multi Actions](multi_actions) | Execute all child actions in sequence |
| null\_action | [Null Action](null_action) | Does nothing, useful in combination with **random\_select** to create actions that are not always executed |
| random\_select | [Random Select](random_select) | Executes one of its child actions at random |
| switch\_actions | [Switch Actions](switch_actions) | Executes a child action selected by a variable value, like a switch/case *(not in World Editor dropdown)* |

## Behavioural State Flow

An AI state can either be an **npc_zone**, which specifies the movement and activity of the bots, or an **npc_punctual_state**. It can also contains its own event handlers, so bots can have different behaviours depending on their current state. The initial state of an NPC group is their parent node in World Editor.

| Action Type | Documentation | Description |
| --- | --- | --- |
| begin\_state | [Begin State](begin_state) |  Switch to another state |
| punctual\_state | [Punctual State](punctual_state) | Suspend the current active state and begin a punctual state, which has no positional behavior |
| punctual\_state\_end | [Punctual State End](punctual_state_end) | Deactivate the current punctual state and return to the previously suspended positional state |
| random\_select\_state | [Random Select State](random_select_state) | Changes the state of the NPC group to one of the listed states at random based on their assigned weights |

## Timers and Event Triggers

Timers and actions that the control the flow of the action logic by triggering events on the NPC group.

| Action Type | Documentation | Description |
| --- | --- | --- |
| set\_punctual\_state\_timeout | [Set Punctual State Timeout](set_punctual_state_timeout) | Timer that triggers the **punctual_state_timeout** event unless the punctual state is ended or changed before the timer elapses |
| set\_state\_timeout | [Set State Timeout](set_state_timeout) | Sets up a timer that triggers the **state_timeout** event unless the state is changed before the timer elapses |
| set\_timer\_t0 .. set\_timer\_t3 | [Set Timer T0-3](set_timer_t0) | Set a timer for a game cycle duration or at a specific Ryzom time that triggers a **timer_t0_triggered** to **timer_t3_triggered** event |
| trigger\_event\_0 .. trigger\_event\_9 | [Trigger Event 0-9](trigger_event_0) | Triggers a **user_event_0** to **user_event_9** event handler for one or more specified other NPC groups |

## Behavioural Actions

These are actions that directly instruct the bots in NPC groups to do specific simple things. For more advanced actions that require variable runtime parameters, use the [built-in AI script functions](code) in the [Code](code) (**code**) action instead. However, it is recommended to prefer using these basic action types whenever no **code** action is required otherwise, for performance savings reasons, as the AI script code is executed in a special purpose bytecode VM which adds another layer of runtime complexity.

| Action Type | Documentation | Description |
| --- | --- | --- |
| despawn | [Despawn](despawn) | Despawn the bots of a specified group, either as soon as they are within visibility of a player, or immediately |
| emot | [Emote](emot) | Plays an emote on either all bots or specified bots within a group *(NOTE: It really is "emot", not "emote")* |
| facing | [Facing](facing) |  Makes the first specified NPC face the second specified NPC |
| npc\_say | [NPC Say](npc_say) | A specified NPC says a literal sentence or DSS ID (*Ryzom Ring* specific) in regular say mode only |
| say | [Say](say) | The first bot in the group says something, with the option to specify the mode of speech |
| sit\_down | [Sit Down](sit_down) | Causes all bots in the group to sit down |
| spawn | [Spawn](spawn) | Spawn all the bots in the NPC group |
| stand\_up | [Stand Up](stand_up) | Make all the bots in the group stand up who are currently sitting |

## Behavioural Activity State

Activity and state changes that affect bot behaviour.

| Action Type | Documentation | Description |
| --- | --- | --- |
| set\_fauna\_activity | [Set Fauna Activity](set_fauna_activity) | Toggle the fauna activity between rest and food |
| set\_flags\_on\_dyn\_zones | [Set Flags on Dyn Zones](set_flags_on_dyn_zones) | Set specified flags on a cell under the current state node |

## General Purpose

Actions of more technical nature.

| Action Type | Documentation | Description |
| --- | --- | --- |
| send\_message | [Send Message](send_message) | Sends a free-form string message to an external service like EGS |

## Special Purpose

Some actions are specific to Ryzom gameplay implementation.

| Action Type | Documentation | Description |
| --- | --- | --- |
| outpost\_giver\_ready | [Outpost Giver Ready](outpost_giver_ready) | Inform the outpost that one of the outpost mission giver groups is ready to spawn *(Deprecated)* |
| outpost\_send\_squad\_status | [Outpost Send Squad Status](outpost_send_squad_status) | Reports squad group status to the outpost manager *(internal, auto-inserted)* |
| outpost\_report\_squad\_leader\_death | [Outpost Report Squad Leader Death](outpost_report_squad_leader_death) | Reports squad leader death to the outpost manager *(internal, auto-inserted)* |
| outpost\_report\_squad\_death | [Outpost Report Squad Death](outpost_report_squad_death) | Reports squad elimination to the outpost manager *(internal, auto-inserted)* |
| spawn\_dyn\_group | [Spawn Dyn Group](spawn_dyn_group) | Legacy dynamic group spawn *(not for production use, prefer AI script)* |

# See also
* [NPC Event Types](/world_editor/npc/event_type) - Events that trigger these actions
* [NPC Event Handler Action](/world_editor/class_doc/npc_event_handler_action)