---
title: AI Script Function Reference
description: 
published: true
date: 2023-03-16T23:04:28.985Z
tags: 
editor: markdown
dateCreated: 2023-03-16T22:20:20.573Z
---

# AI Script Functions

Reference list of native AI script functions.

## Utility

| Function | Documentation | Descriptio |
| --- | --- | --- |
| (c)context() | [Context](context) | Returns the script context of the current or specified NPC group |
| ()import(s) | [Import](import) | Import and execute a script defined in a script rep |
| ()warning(s)<br>()warning(f)<br>()info(s)<br>()info(f)<br>()debug(s)<br>()debug(f) | [Warning, Info, and Debug](warning_info_debug) | Log output messages to the AIS console during AI script execution |
| ()break() | [Break](break) | Immediately stops the AIS *(Not for production use)* |

## Spawn and Despawn

| Function | Documentation | Description |
| --- | --- | --- |
| ()spawn() | [Spawn](spawn) | Spawn the current group |
| ()despawn(f) | [Despawn](despawn) | Despawn the current group |
| ()spawnManager(s) | [Spawn Manager](spawn_manager) | Spawns the specified NPC manager |
| ()despawnManager(s) | [Despawn Manager](despawn_manager) | Despawns an NPC manager |

## General Purpose Timers and Event Triggers

| Function | Documentation | Description |
| --- | --- | --- |
| ()setEvent(f) | [Set Event](set_event) | Trigger a user event by ID between 0 and 9 |
| ()setTimer(f, f) | [Set Timer](set_timer) | Starts a timer with ID between 0 and 3 and a specified trigger delay time |
| ()timerSetRyzomDaytime(f, f, f) | [Timer Set Ryzom Daytime](timer_set_ryzom_daytime) | Sets a timer at a specified hour in Ryzom time and starts it |
| ()timerDisable(f) | [Timer Disable](timer_disable) | Disable a timer |
| ()timerSuspend(f) | [Timer Suspend](timer_suspend) | Suspend a timer |
| ()timerResume(f) | [Timer Resume](timer_resume) | Resume a timer |
| ()timerAdd(f, f) | [Timer Add](timer_add) | Extend a timer by adding a time delta |
| (f)timerIsEnabled(f) | [Timer Is Enabled](timer_is_enabled) | Check if a timer is enabled |
| (f)timerIsSuspended(f) | [Timer Is Suspended](timer_is_suspended) | Returns whether a timer is suspended or not |

## Behavioural Logic State

| Function | Documentation | Description |
| --- | --- | --- |
| (s)getStateName() | [Get State Name](get_state_name) | Returns the name of the group's current state |
| ()postNextState(s) | [Post Next State](post_next_state) | Triggers a state change by posting the next state with the given name |

## Behaviour Activity Movement State

| Function | Documentation | Description |
| --- | --- | --- |
| ()startWander(f) | [Start Wander](start_wander) | Set activity to wander in current position |
| ()startMoving(f, f, f) | [Start Moving](start_moving) | Sets an activity to move a group to a specified position |
| ()followPlayer(s, f) | [Follow Player](follow_player) | Sets the AI activity to follow the given player with the specified radius |
| ()moveToZone(s, s) | [Move To Zone](move_to_zone) | Moves the current group from one zone to another |
| ()waitInZone(s) | [Wait in Zone](wait_in_zone) | Makes the group wander in the specified zone |
| ()stopMoving() | [Stop Moving](stop_moving) | Makes the group stop moving and stand at its current position |
| ()wander() | [Wander](wander) | Makes the group wander in the current npc state zone |

## Behaviour Actions

| Function | Documentation | Description |
| --- | --- | --- |
| ()sitDown() | [Sit Down](sit_down) | Make the group sit down |
| ()standUp() | [Stand Up](stand_up) | Make the group stand up |
| ()emote(c, s, s)<br>()emote(s, s)<br>()emote(s) | [Emote](emote) | Launch an emote for a bot or a group of bots |
| ()facing(f)<br>()facing(c, s, c, s) | [Facing](facing) | Make all NPCs in a group face a certain direction or make one NPC turn and face another NPC |

## Group Behaviour State Properties

| Function | Documentation | Description |
| --- | --- | --- |
| ()setAggro(f, f) | [Set Aggro](set_aggro) | Set the aggro range and update period of the current group |
| ()setCanAggro(f) | [Set Can Aggro](set_can_aggro) | Set whether a bot can aggro or not |
| ()setAttackable(f) | [Set Attackable](set_attackable) | Set a group as attackable or non-attackable by bots and players |
| ()setPlayerAttackable(f) | [Set Player Attackable](set_player_attackable) | Set whether a group is attackable by players or not |
| ()setBotAttackable(f) | [Set Bot Attackable](set_bot_attackable) | Set whether the group is attackable by bots or not |
| ()setFactionAttackableAbove(s, f, f) | [Set Faction Attackable Above](set_faction_attackable_above) | Set the attackable status of a group based on player faction fame threshold |
| ()setFactionAttackableBelow(s, f, f) | [Set Faction Attackable Below](set_faction_attackable_below) | Makes a group attackable by players with negative fame for a specific faction |
| ()ignoreOffensiveActions(f) | [Ignore Offensive Actions](ignore_offensive_actions) | Makes the bots of the group ignore offensive actions issued on them |
| ()maxHitRange(f) | [Max Hit Range](max_hit_range) | Sets the maximum hit range possible for players to hit a particular NPC group |
| ()setMode(s) | [Set Mode](set_mode) | Sets the mode of every bot of a group (e.g. "eat", "rest", ...) |
| ()setActivity(s) | [Set Activity](set_activity) | Sets the activity of the group to a specified value (e.g. "guard", "normal", "bandit", ...) |
| ()setDespawnTime(f) | [Set Despawn Time](set_despawn_time) | Set the time before the current group is despawned |
| ()setRespawnTime(f) | [Set Respawn Time](set_respawn_time) | Sets the time in game cycles before the current group being respawned |
| ()setAutoSpawn(f) | [Set Auto Spawn](set_auto_spawn) | Sets whether the current group should respawn automatically after despawn |
| ()setFactionProp(s, s) | [Set Faction Prop](set_faction_prop) | Sets the faction, ennemyFaction, or friendFaction property of the group's faction profile |
| ()setSheet(s) | [Set Sheet](set_sheet) | Change the sheet of a creature |
| ()setClientSheet(s) | [Set Client Sheet](set_client_sheet) | Change the client sheet of a creature to affect its visual appearance |

## Stat Parameter Changes

| Function | Documentation | Description |
| --- | --- | --- |
| ()setMaxHP(f, f) | [Set Max HP](set_max_hp) | Sets the maximum HP level of all bots in the group |
| ()setHPScale(f) | [Set HP Scale](set_hp_scale) | Sets the current HP level of each bot of a group based on a percentage of its max HP, which can be used to kill an NPC or fauna bot
| ()downScaleHP(f)<br>()upScaleHP(f)<br>()scaleHP(f) | [Scale HP](scale_hp) | Modify the current HP of bots by scaling it down, restoring a percentage of missing HP, or scaling it up by a percentage of current HP |
| ()setHPLevel(f) | [Set HP Level](set_hp_level) | Adds a factor of their max HP to the current HP level of each bot in the group *(Badly named function)* | |
| ()addHP(f) | [Add HP](add_hp) | Adds hit points to each bot in the group |
| ()addHpUpTrigger(f, f)<br>()addHpUpTrigger(f, s) | [Add HP Up Trigger](add_hp_up_trigger) | Register a user event or script function to trigger when a bot's HP level increases and crosses a threshold |
| ()delHpUpTrigger(f, f)<br>()delHpUpTrigger(f, s) | [Delete HP Up Trigger](del_hp_up_trigger) | Unregister a previously registered HP increase trigger |
| ()addHpDownTrigger(f, f)<br>()addHpDownTrigger(f, s) | [Add HP Down Trigger](add_hp_down_trigger) | Register a user event or script function to trigger on HP decreases that cross a threshold |
| ()delHpDownTrigger(f, f)<br>()delHpDownTrigger(f, s) | [Delete HP Down Trigger](del_hp_down_trigger) | Unregisters a trigger on HP decreases for a specified user event or script function |

## Fighting actions and stuff

| Function | Documentation | Description |
| --- | --- | --- |
| ()aiAction(s) | [AI Action](ai_action) | Triggers an AI action, such as attacking, healing, or casting spells, on the current target, defined by its sheet name |
| ()aiActionSelf(s) | [AI Action Self](ai_action_self) | Triggers an AI action, such as aura and self heal on the bot itself, defined by its sheet name |
 
## Teleport Functions

| Function | Documentation | Description |
| --- | --- | --- |
| ()summonPlayer(f, s) | [Summon Player](summon_player) | Summons a player to a bot by using the player's EntityId and the index of the bot |
| ()teleportNear(f, f, f, c) | [Teleport Near](teleport_near) | Teleports a player to a specific location and sends notification user events of the teleportation to the specified NPC group |
| ()teleportPlayer(s, f, f, f, f) | [Teleport Player](teleport_player) | Teleports a player to a specified position with a given heading |

## Ring Behaviour Actions

| Function | Documentation | Description |
| --- | --- | --- |
| ()talkTo(s, c) | [Talk To](talk_to) | Adds an entry to the NPC contextual menu allowing a player to talk to the NPC |
| ()giveReward(s, s, s, s, c) | [Give Reward](give_reward) | Send a reward to a player and notify the specified NPC group |
| ()npcSay(s, s)<br>()npcSay(c, s, s) | [NPC Say](npc_say) | Make an NPC say a text in chat |
| ()setPlayerController(s, s) | [Set Player Controller](set_player_controller) | Make a player control a NPC |
| ()clearPlayerController(s) | [Clear Player Controller](clear_player_controller) | Stops an NPC from being controlled by a player |
| ()activateEasterEgg(f, f, f, s, f, f, f, f, s, s, s) | [Activate Easter Egg](activate_easter_egg) | Activate an Easter Egg, a lootable item in a Ryzom Ring scenario |
| ()deactivateEasterEgg(f, f, f) | [Deactivate Easter Egg](deactivate_easter_egg) | Deactivates an Easter Egg that was spawned by a Ryzom Ring scenario |
| ()receiveMissionItems(s, s, c) | [Receive Mission Items](receive_mission_items) | Allows a targeted NPC to request mission items from a player and trigger events accordingly |
| ()giveMissionItems(s, s, c) | [Give Mission Items](give_mission_items) | Add a contextual menu to a targeted NPC that proposes to give mission items to the player and triggers events accordingly |

## Weird Ring Stuff
| Function | Documentation | Description |
| --- | --- | --- |
| ()dssMessage(f, s, s, s) | [DSS Message](dss_message) | Calls the DSS function `CAnimationModule::dssMessage` |
| ()setScenarioPoints(f, f) | [Set Scenario Points](set_scenario_points) | Calls the DSS function `CAnimationModule::setScenarioPoints` |
| ()startScenarioTiming(f) | [Start Scenario Timing](start_scenario_timing) | Calls the DSS function `CAnimationModule::startScenarioTiming` |
| ()endScenarioTiming(f) | [End Scenario Timing](end_scenario_timing) | Calls the DSS function `CAnimationModule::endScenarioTiming` |
| ()dssStartAct(f, f) | [DSS Start Act](dss_start_act) | Start the specified act of the scenario in a DSS session |

## Weird Event stuff

| Function | Documentation | Description |
| --- | --- | --- |
| ()rename(s) | [Rename](rename) | Changes the displayed name of all bots in a group |
| ()vpx(s) | [VPX](vpx) | Sets the VisualPropertyA, VisualPropertyB, or VisualPropertyC bitfield value for a bot NPC |
| (f, f)getMidPos() | [Get Mid Pos](get_mid_pos) | Returns the position (x, y) of the current group |
| ()setUrl(s, s) | [Set URL](set_url) | Sets the name and URL of an action in the bot's right-click context menu |
| ()clearUrl() | [Clear URL](clear_url) | Removes the URL action from the bot's right-click context menu |
| ()despawnBotByAlias(s) | [Despawn Bot by Alias](despawn_bot_by_alias) | Despawn a specific bot in the current NPC group by its alias |
| ()setBotHPScaleByAlias(f, s) | [Set Bot HP Scale by Alias](set_bot_hp_scale_by_alias) | Sets the HP scale of a specific bot in the current group based on its alias |

## Variadic Phrase Translation

| Function | Documentation | Description |
| --- | --- | --- |
| ()phraseBegin() | [Phrase Begin](phrase_begin) | Clears the parameters stack used when creating a customized message via other phrase functions |
| ()phrasePushValue(s, f) | [Phrase Push Value](phrase_push_value) | Push a numeric value onto the parameter stack used for creating customized messages |
| ()phrasePushString(s, s) | [Phrase Push String](phrase_push_string) | Push a value as a string on the parameter stack |
| ()phraseEndNpcMsg(f, s, s) | [Phrase End NPC Msg](phrase_end_npc_msg) | Send a message with parameters through a bot chat bubble |
| ()phraseEndSystemMsg(f, s, s) | [Phrase End System Msg](phrase_end_system_msg) | Send a message with parameters through a system broadcast message |
| ()phraseEndEmoteMsg(f, s) | [Phrase End Emote Msg](phrase_end_emote_msg) | Send a custom emote message with parameters through a chat message |
| ()setSimplePhrase(s, s) | [Set Simple Phrase](set_simple_phrase) | Defines a new phrase ID with associated text |

## Player Info

| Function | Documentation | Description |
| --- | --- | --- |
| (s)getCurrentPlayerEid() | [Get Current Player Eid](get_current_player_eid) | Gets the entity id of the player that is clicking on a bot |
| (f)isPlayerAlived(s) | [Is Player Alived](is_player_alived) | Checks if a player is alive based on their entity ID |
| (f)getPlayerStat(s, s) | [Get Player Stat](get_player_stat) | Retrieve a specific player stat given a player EntityId and the stat name |
| (f)getPlayerDistance(f, s) | [Get Player Distance](get_player_distance) | Calculate the distance between a player and a bot in meters |

## EGS Player Info Query

| Function | Documentation | Description |
| --- | --- | --- |
| ()queryEgs(s, s, c, f, s)<br>()queryEgs(s, s, s, c, f, s) | [Query EGS](query_egs) | Sends a query message to EGS to get information about a player, triggering a user event in response |
| (f)getEventParam(f)<br>(s)getEventParam(f) | [Get Event Param](get_event_param) | Retrieves the content of a parameter received by an EGS **ai_event** message |

## Bot Info

| Function | Documentation | Description |
| --- | --- | --- |
| (s)getCurrentSpeakerEid() | [Get Current Speaker Eid](get_current_speaker_eid) | Returns the entity ID of the bot on which the player is clicking |
| (s)getName(c) | [Get Name](get_name) | Retrieves the name of an NPC group |
| (f)getBotIndex(s) | [Get Bot Index](get_bot_index) | Get the bot index in the group by its entity ID |
| (s)getBotEid(f) | [Get Bot Eid](get_bot_eid) | Get the bot's entity ID by its index in the group |
| (f)getBotIndexByName(s) | [Get Bot Index by Name](get_bot_index_by_name) | Returns the index of a bot in a group by its name, or -1 if not found |
| (f)isBotAlived(f) | [Is Bot Alived](is_bot_alived) | Test if a specific bot in the current group is alive |
| (f)isAlived()<br>(f)isGroupAlived() | [Is Alived](is_alived) | Checks if a group is spawned and at least one bot is alive |

## Aggro List Functions

| Function | Documentation | Description |
| --- | --- | --- |
| ()clearAggroList()<br>()clearAggroList(f) | [Clear Aggro List](clear_aggro_list) | Reset the aggro lists of a bot group |
| (f)getAggroListSize(f) | [Get Aggro List Size](get_aggro_list_size) | Returns the size of the aggro list of a bot |
| (s)getAggroListElement(f, f) | [Get Aggro List Element](get_aggro_list_element) | Retrieve the Entity ID of a player from the aggro list by bot and player index |
| (s)getCurrentPlayerAggroListTarget(f) | [Get Current Player Aggro List Target](get_current_player_aggro_list_target) | Returns the entity ID of the player with the most aggro in the aggro list of a bot |
| ()setAggroListTarget(f, s) | [Set Aggro List Target](set_aggro_list_target) | Maximizes the aggro of a target from the aggro list of a bot |
| ()setGroupAggroListTarget(s) | [Set Group Aggro List Target](set_group_aggro_list_target) | Maximizes the aggro of a target from the aggro list of one bot for the entire group |
| ()setManagerAggroListTarget(s, s) | [Set Manager Aggro List Target](set_manager_aggro_list_target) | Maximizes the aggro of a target of one bot to matching groups in the same NPC manager |

## Bot Chat Menu

| Function | Documentation | Description |
| --- | --- | --- |
| ()addBotChat(s) | [Add Bot Chat](add_bot_chat) | Add an entry to the botchat menu of every bot in the group |
| ()clearBotChat() | [Clear Bot Chat](clear_bot_chat) |  Remove all entries from the botchat menu of every bot of the group |

## Bot Profile Parameters

| Function | Documentation | Description |
| --- | --- | --- |
| ()addProfileParameter(s)<br>()addProfileParameter(s, s)<br>()addProfileParameter(s, f) | [Add Profile Parameter](add_profile_parameter) | Add a profile parameter to the current group |
| ()removeProfileParameter(s) | [Remove Profile Parameter](remove_profile_parameter) | Remove a profile parameter from the current group |
| ()addPersistentProfileParameter(s)<br>()addPersistentProfileParameter(s, s)<br>()addPersistentProfileParameter(s, f) | [Add Persistent Profile Parameter](add_persistent_profile_parameter) | Adds a profile parameter to the current group |
| ()removePersistentProfileParameter(s) | [Remove Persistent Profile Parameter](remove_persistent_profile_parameter) | Remove a profile parameter from the current group |

## Persistency Functions

| Function | Documentation | Description |
| --- | --- | --- |
| (s)dataGetVar(s)<br>(f)dataGetVar(s) | [Data Get Var](data_get_var) | Retrieve the content of a script data variable |
| ()dataSetVar(s, s)<br>()dataSetVar(s, f) | [Data Set Var](data_set_var) | Change the content of a script data variable |
| ()dataSave() | [Data Save](data_save) | Save all previously written script data variables to file *(Not actually implemented)* |

## Dynamic NPC Group Creation

| Function | Documentation | Description |
| --- | --- | --- |
| (c)newNpcChildGroup(s, s, s)<br>()newNpcChildGroup(s, s, s)<br>(c)newNpcChildGroup(s, s, s, f)<br>()newNpcChildGroup(s, s, s, f) | [New NPC Child Group](new_npc_child_group) | Creates a dynamic NPC group with a parent/children relation |
| (c)newNpcChildGroupPos(s, s, f, f)<br>()newNpcChildGroupPos(s, s, f, f)<br>(c)newNpcChildGroupPos(s, s, f, f, f)<br>()newNpcChildGroupPos(s, s, f, f, f) | [New NPC Child Group Pos](new_npc_child_group_pos) | Create a dynamic NPC group with a parent/children relation based on the provided position |
| (c)newNpcChildGroupMl(s, s, s, f)<br>()newNpcChildGroupMl(s, s, s, f)<br>(c)newNpcChildGroupMl(s, s, s, f, f)<br>()newNpcChildGroupMl(s, s, s, f, f) | [New NPC Child Group Multilevel](new_npc_child_group_ml) | Creates a multilevel dynamic NPC group with a parent/children relation |
| (c)newNpcChildGroupPosMl(s, s, f, f, f)<br>()newNpcChildGroupPosMl(s, s, f, f, f)<br>(c)newNpcChildGroupPosMl(s, s, f, f, f, f)<br>()newNpcChildGroupPosMl(s, s, f, f, f, f) | [New NPC Child Group Pos Multilevel](new_npc_child_group_pos_ml) | Create a multilevel dynamic NPC group with a parent/children relation based on the provided position |

## Primitive Lookup for Dynamic NPC Behaviour

| Function | Documentation | Description |
| --- | --- | --- |
| (s)getGroupTemplateWithFlags(s, s)<br>(s)getGroupTemplateWithFlags(s, s, s) | [Get Group Template With Flags](get_group_template_with_flags) | Get a randomly chosen group template name that matches specified flags |
| (s)getZoneWithFlags(s, s, s)<br>(s)getZoneWithFlags(s, s, s, s) | [Get Zone With Flags](get_zone_with_flags) | Selects a zone based on a set of flags and returns the name of the selected zone |
| (s)getNeighbourZoneWithFlags(s, s, s)<br>(s)getNeighbourZoneWithFlags(s, s, s, s) | [Get Neighbour Zone With Flags](get_neighbour_zone_with_flags) | Returns the name of a zone matching the specified flags in the current or neighbouring cells |
| (s)getNearestZoneWithFlags(f, f, s, s)<br>(s)getNearestZoneWithFlags(f, f, s, s, s)<br>(s)getNearestZoneWithFlagsStrict(f, f, s, s)<br>(s)getNearestZoneWithFlagsStrict(f, f, s, s, s) | [Get Nearest Zone With Flags](get_nearest_zone_with_flags) | Return the zone nearest to a specified point that matches a set of specified criteria, with or without considering the zone's free space |

## Named Entities

| Function | Documentation | Description |
| --- | --- | --- |
| ()createNamedEntity(s) | [Create Named Entity](create_named_entity) | Creates a named entity in the current AI service |
| ()setNamedEntityProp(s, s, s)<br>()setNamedEntityPropCb(s, s, s) | [Set Named Entity Prop](set_named_entity_prop) | Set a property of an existing named entity |
| (s)getNamedEntityProp(s, s) | [Get Named Entity Prop](get_named_entity_prop) | Returns the content of a named entity property |
| ()destroyNamedEntity(s) | [Destroy Named Entity](destroy_named_entity) | Destroy a named entity |
| ()addNamedEntityListener(s, s, f)<br>()addNamedEntityListener(s, s, s) | [Add Named Entity Listener](add_named_entity_listener) | Associates a user event or script function in the current NPC group to trigger when a named entity property changes |
| ()delNamedEntityListener(s, s, f)<br>()delNamedEntityListener(s, s, s) | [Delete Named Entity Listener](del_named_entity_listener) | Removes a listener in the current NPC group from a named entity property |

## Dynamic Zone Energy

| Function | Documentation | Description |
| --- | --- | --- |
| ()setDynEnergy(s, f, f) | [Set Dyn Energy](set_dyn_energy) | Set energy values on an index, on all groups matching the specified request |
| ()copyDynEnergy(s, f, f) | [Copy Dyn Energy](copy_dyn_energy) | Copy energy values from one index to another on groups that match a specified request |

## Zone

| Function | Documentation | Description |
| --- | --- | --- |
| setZoneState(s, f) | [Set Zone State](set_zone_state) | Sets the active state flag of a zone |

## Outpost
| Function | Documentation | Description |
| --- | --- | --- |
| (s)getOutpostStateName() | [Get Outpost State Name](get_outpost_state_name) | Returns the name of the current outpost state for a group that is in an outpost NPC manager |
| (f)isOutpostTribeOwner() | [Is Outpost Tribe Owner](is_outpost_tribe_owner) | Returns whether the current outpost owner is a tribe or not |
| (f)isOutpostGuildOwner() | [Is Outpost Guild Owner](is_outpost_guild_owner) | Checks if the current outpost owner is a guild or not |
| ()setOupostMode(s, s) | [Set Oupost Mode](set_oupost_mode) | Sets the outpost mode of a group of NPCs based on the specified side and alias |

## Time and Date

| Function | Documentation | Description |
| --- | --- | --- |
| (s)getServerTime() | [Get Server Time](get_server_time) | Returns the current server time as a string in seconds since 1970 |
| (s)getServerTimeStr() | [Get Server Time String](get_server_time_str) | Returns the server time as a debug string |
| (s)getRyzomDate() | [Get Ryzom Date](get_ryzom_date) | Returns the Ryzom game cycle tick count |
| (s)getRyzomDateStr() | [Get Ryzom Date String](get_ryzom_date_str) | Returns the current Ryzom date and time as a debug string |

## Math Functions
| Function | Documentation | Description |
| --- | --- | --- |
| (f)clamp(f, f, f) | [Clamp](clamp) | Restricts a value between two limits and returns the clamped value |
| (f)min(f, f) | [Min](min) | Returns the lowest of two values |
| (f)max(f, f) | [Max](max) | Returns the highest of two values |
| (f)rndm(f, f) | [Random](rndm) | Generates a random float value within the specified inclusive min and exclusive max bounds |
| (f)floor(f) | [Floor](floor) | Returns the highest integer lower than or equal to a given real value |
| (f)ceil(f) | [Ceil](ceil) | Returns the lowest integer higher than or equal to an input value |
| (f)round(f) | [Round](round) | Rounds the input value to the nearest integer |
| (f)abs(f) | [Abs](abs) | Returns the absolute value of the input value |
| (f)sin(f) | [Sin](sin) | Returns the sinus of the input value |
| (f)asin(f) | [Asin](asin) | Returns the arcsine of an input value |
| (f)sinh(f) | [Sinh](sinh) | Returns the hyperbolic sinus of an input value |
| (f)cos(f) | [Cos](cos) | Returns the cosine of an input value |
| (f)acos(f) | [Acos](acos) | Returns the arccosine of an input value |
| (f)cosh(f) | [Cosh](cosh) | Returns the hyperbolic cosine of the input value |
| (f)tan(f) | [Tan](tan) | Returns the tangent of a given input value |
| (f)atan(f) | [Atan](atan) | Returns the arctangent of the input value |
| (f)tanh(f) | [Tanh](tanh) | Returns the hyperbolic tangent of the input value |
| (f)sqrt(f) | [Sqrt](sqrt) | Returns the square root of a given number |
| (f)exp(f) | [Exp](exp) | Returns the exponent of the input value (i.e. e^x) |
| (f)pow(f, f) | [Pow](pow) | Returns the result of a base raised to the power of an exponent |

## String Functions

| Function | Documentation | Description |
| --- | --- | --- |
| (f)strlen(s) | [Strlen](strlen) | Returns the length of a string |
| (s)substr(s, f, f) | [Substring](substr) | Returns a substring of a given string starting at a specified index with a specified length |
| (f)strtof(s)<br>(f, f)strtof(s)<br>(f, f, f)strtof(s) | [String to Float](strtof) | Convert a string to a float |


## NeL Variables

| Function | Documentation | Description |
| --- | --- | --- |
| ()setNelVar(s, f)<br>()setNelVar(s, s) | [Set NeL Variable](set_nel_var) | Set the content of a NeL variable |
| (f)getNelVar(s)<br>(s)getNelVar(s) | [Get NeL Variable](get_nel_var) | Retrieves the content of a NeL variable |
| ()delNelVar(s, f)<br>()delNelVar(s, s) | [Delete NeL Variable](del_nel_var) | Delete a NeL variable |
| ()setGlobalNelVar(s, f)<br>()setGlobalNelVar(s, s) | [Set Global NeL Variable](set_global_nel_var) | Set the content of a NeL variable globally |

## Internal

| Function | Documentation | Description |
| --- | --- | --- |
| ()loadFile(s) | [Load File](load_file) | Loads an AI script file, compiles it and interprets the code for the group *(Not for production use)* |
| ()setHealer(f) | [Set Healer](set_healer) | Sets the group as a healer *(Not ready for production use)* |
| ()setConditionSuccess(f) | [Set Condition Success](set_condition_success) | Set the success status of a `dynamic_if` condition *(Internal behaviour)* |

# See also

* [AI Script](/world_editor/npc/action_type/code)
