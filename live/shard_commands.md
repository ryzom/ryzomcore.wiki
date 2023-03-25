---
title: Shard Commands
description: 
published: true
date: 2023-03-25T02:08:26.914Z
tags: 
editor: markdown
dateCreated: 2020-04-16T06:28:26.363Z
---

This reference guide contains a list of shard commands in Ryzom Core, along with their syntax, arguments, and usage for both players and administrators.

To use the commands in-game, make sure your account is flagged with the appropriate privileges. You can then use the following chat commands depending on your target: 
- On yourself: `/a <command>` 
- On your target: `/b <command>` 
- On someone else: `/c <target name> <command>`

If you want to grant full developer privileges to your account, you can do so by adding `:DEV:` to the `Privilege` column of your account in the `user` table of your `nel` database. Execute the following SQL query, replacing `UId=1` with your account's actual `UId` value in the database:

```sql
UPDATE USER SET Privilege=':DEV:' WHERE UId=1;
```

> The required privileges for each command can be adjusted in `code/ryzom/server/data_shard/egs/client_commands_privileges.txt`.
> Command implementation can be found under `code/ryzom/server/src/entities_game_service/admin.cpp`.
{.is-info}


# Player Management
## Character Information
- infos, targetInfos, displayInfosOnTarget, checkTargetSP, monitorMissions, stopMonitorMissions, characterMissionDump, logXpGain

| Command | Target | Arguments | Privileges | Description |
| --- | --- | --- | --- | --- |
| changeVar | player | `<var> <val>` | :DEV:SGM:GM: | Change a [variable of a player](./player_variables) |

## Inventory and Items
- createItemInBag, createItemInInv, createItemInTmpInv, createNamedItemInBag, createFullArmorSet, setItemSapLoad

| Command | Target | Arguments | Privileges | Description |
| --- | --- | --- | --- | --- |
|eventSetItemCustomText| player | `<inventory> <slot in inventory> <text>` |:DEV:SGM:GM:EM:|Set the custom text of an item; for scroll-like items, it is the text displayed in the help window|
|eventResetItemCustomText| player | `<inventory> <slot in inventory>` |:DEV:SGM:GM:EM:|Reset the custom text of an item to an empty string|

## Skills and Abilities
- learnAllBricks, learnAllForagePhrases, learnAllPhrases, learnBrick, unlearnBrick, learnPhrase, setSkillsToMaxValue, addSkillPoints, addXPToSkill

## Teleportation and Movement
- teleport, tpPosFlag, summon, dismiss, root, unroot

## Muting and Unmuting
- mute, unmute, muteUniverse, unmuteUniverse, ignoreTells

# Guild Management
## Guild Information
- listGuildMembers, getEventFaction

## Guild Members
- addGuildMember, setGuildLeader, setGuildMemberGrade, guildInvite, updateGuildMembersList

## Guild Settings and Configuration
- renameGuild, setGuildDescription, setGuildMessage, clearGuildMessage, guildMOTD, setGuildChargePoint, addGuildXp

# Teleportation and Positioning
- addPosFlag, delPosFlag, dismiss, listPosFlags, loadFromPDR, loadFromXML, lPosFlags, teleport, tpPosFlag, farTPPush, farTPReturn

# Chat and Communication
- broadcast, mute, muteUniverse, motd, universe, unmute, unmuteUniverse

# Missions and Quests
- failMission, forceTargetToDie, monitorMissions, progressMission, stopMonitorMissions, forceMissionProgress, characterMissionDump, removeMission, addMission

# Event Management
- displayForageRM, displayInfosOnTarget, dodge, execPhrase, executeSabrinaPhrase, parry, resurrected, saveToPDR, saveToXML, setPosFlag

| Command | Target | Arguments | Privileges | Description |
| --- | --- | --- | --- | --- |
|eventCreateNpcGroup | *N/A* | `<nbBots> <sheet>`<br>`[<dispersionRadius=10m>] [<spawnBots=true>]`<br>` [<orientation=random|self|-360..360>]`<br>`[<name>] [<x>] [<y>] [client_sheet]`<br>`[inVIllage?inOutpost?inStable?inAtys?]` |:DEV:SGM:GM:EM:|Create a group of non-playable characters (NPCs)|
|eventNpcGroupScript | bot | `<script>` |:DEV:SGM:GM:EM:|Execute a script on an NPC group for an event|
|eventSetBotName| bot | `<name>` |:DEV:SGM:GM:EM:|Set the name of a bot|
|eventSetBotScale| bot | `<scale in %>` |:DEV:SGM:GM:EM:|Set the scale of a bot|
|eventSetNpcGroupAggroRange| bot | `<range>` |:DEV:SGM:GM:EM:|Set the range within which a NPC group becomes aggressive towards players or other entities|
|eventSetFaunaBotAggroRange| bot | `<not hungry range>`<br>`[<hungry range> [<hunting range>]]` |:DEV:SGM:GM:EM:|Set the aggro ranges for different states of hunger of a fauna creature|
|eventResetFaunaBotAggroRange| bot | *N/A* |:DEV:SGM:GM:EM:|Reset the aggro range of a fauna creature to its default values|
|eventSetBotCanAggro| bot | `<can aggro>` |:DEV:SGM:GM:EM:|Define whether a creature can take aggro for another entity|
|eventSetBotSheet| bot | `<sheet id>` |:DEV:SGM:GM:EM:|Change the sheet of a bot|
|eventSetBotFaction| bot | `<faction>|default` |:DEV:SGM:GM:EM:|Change the faction of a bot|
|eventSetBotFameByKill| bot | `<fame>|default` |:DEV:SGM:GM:EM:|Change the amount of fame earned for the bot's faction when it is killed|
|eventSetBotURL| bot | `[<url>]` |:DEV:SGM:GM:EM:|Set the URL of a bot|
|eventSetBotURLName| bot | `<name>` |:DEV:SGM:GM:EM:|Set the name of the URL of a bot|

# Outpost Management
- outpostBanGuild, outpostBanPlayer, outpostUnbanGuild, outpostUnbanPlayer

# NPC and Shop Management
- displayShopSelector

# Ryzom Ring

| Command | Target | Arguments | Privileges | Description |
| --- | --- | --- | --- | --- |
| dssTarget | player | `[<cmd>]` | *N/A* | Ask the DSS (Dynamic Scenario Service) to perform an AM (Adventure Master) action on the player's target |

# To be sorted

|Command|Privileges|Description|
|:----|:----|:----|
|addGuildMember|DEV:SGM:GM:EM:|Add a new member to a guild|
|addGuildXp|DEV:SGM:GM:EM:|Add XP to a guild|
|addPetAnimal|DEV:SGM:GM:EM:|Add a pet animal to a character|
|addPosFlag|DEV:SGM:GM:EM:|Add a new position flag|
|addSkillPoints|DEV:SGM:GM:EM:|Add skill points of given type (Fight=0, Magic=1, Craft=2, Harvest=3) to a player|
|addXPToSkill|DEV:SGM:GM:EM:|Gain experience in the given skill|
|broadcast|DEV:SGM:GM:EM:VG:|Broadcast a message to all players|
|changeHairCut|DEV:SGM:GM:EM:|Change the haircut of a player|
|changeMode|DEV:SGM:GM:|Change the mode of a player|
|checkTargetSP|DEV:SGM:GM:|Check the skill points of a player|
|clearEventFaction|DEV:SGM:GM:|Clear the event faction of a player|
|clearFriendsList|DEV:SGM:GM:|Clear the friend list of a player|
|clearGuildMessage|N/A|Clear the guild message of the day|
|clearIgnoreList|DEV:SGM:GM:|Clear the ignore list of a player|
|clearIsFriendOfList|DEV:SGM:GM:|Clear the "is friend of" list of a player|
|createItemInBag|DEV:SGM:GM:EM:|Create an item and put it in the player's bag|
|createItemInInv|DEV:|Create an item and put it in the given player's inventory|
|createItemInTmpInv|DEV:SGM:GM:EM:|Create an item and put it in the player's temporary inventory|
|createNamedItemInBag|DEV:SGM:|Create a named item and put it in the player's bag|
|createFullArmorSet|DEV:SGM:GM:EM:|Create and equip a player with a chosen full armor set, specifying the race (fyros/matis/zorai/tryker), type (light/medium/heavy) and quality|


|Command|Privileges|Description|
|:----|:----|:----|
|delPosFlag|DEV:SGM:GM:EM:|Delete a position flag|
|dismiss|DEV:SGM:GM:VG:SG:EM:EG:|Teleport a player back to their former position (before the last call to summonPlayer)|
|displayForageRM|DEV:SGM:GM:EM:|Display forageable raw materials near the player or at a specified position|
|displayInfosOnTarget|DEV:SGM:GM:EM:|Display information about the entity target|
|dodge|N/A|Set the defense mode to dodge|
|execPhrase|DEV:SGM:GM:|Execute a phrase with given bricks|
|executeSabrinaPhrase|DEV:SGM:GM:|Execute a Sabrina phrase|
|failMission|DEV:SGM:GM:|Force a mission to fail|
|forceTargetToDie|DEV:SGM:GM:|Force the entity target to die|
|getEventFaction|DEV:SGM:GM:|Get the event faction of a player|
|giveRespawnPoint|DEV:SGM:GM:|Give a respawn point to a player|
|guildInvite|N/A|Send a guild invite to a player character without distance constraint|
|guildMOTD|N/A|Set the guild message of the day (officer and higher-graded guild members only)|
|ignoreTells|DEV:SGM:GM:VG:SG:EM:EG:|Ignore incoming tells|
|infos|DEV:SGM:GM:VG:SG:G:EM:EG:|Give information about the character|
|killMob|DEV:SGM:GM:EM:EG:|Kill the mob that is targeted by the targeted entity <!-- This command is a bit weird, it acts on the target's target --> |
|learnAllBricks|DEV:SGM:GM:EM:|Learn all possible bricks for a player's skill values|
|learnAllForagePhrases|DEV:SGM:GM:EM:|Learn all forage phrases starting at a specified index|
|learnAllPhrases|DEV:SGM:GM:EM:|Learn all possible phrases for a player's skill values|
|learnBrick|DEV:SGM:GM:EM:|Learn a given brick|
|unlearnBrick|DEV:SGM:GM:EM:|Unlearn a given brick|
|learnPhrase|DEV:SGM:GM:EM:|Learn a phrase and set it at the specified index knownPhraseIndex|
|listGuildMembers|DEV:SGM:GM:EM:|Display a list of guild members|
|listPosFlags|DEV:SGM:GM:VG:SG:G:EM:EG:|List position flags|
|loadFromPDR|DEV:SGM:|Load a character from a binary PDR file|
|loadFromXML|DEV:SGM:|Load a character from an XML file|


|Command|Privileges|Description|
|:----|:----|:----|
|logXpGain|DEV:SGM:GM:|Toggle whether to log xp gain infos for the specified player on or off|
|lPosFlags|DEV:SGM:GM:VG:SG:G:EM:EG:|List position flags in short format within an optional radius|
|monitorMissions|DEV:SGM:GM:|Monitor missions of the given player|
|motd|DEV:SGM:GM:VG:|Set the current message of the day|
|mute|DEV:SGM:GM:EM:VG:SG:|Mute a user for a specified duration|
|muteUniverse|DEV:SGM:GM:EM:VG:SG:|Mute the universe channel for a specified duration|
|outpostBanGuild|DEV:SGM:GM:EM:|Ban a guild for an outpost conflict for a specific duration|
|outpostBanPlayer|DEV:SGM:GM:EM:|Ban a character for an outpost conflict for a specific duration|
|outpostUnbanGuild|DEV:SGM:GM:EM:|Unban a guild for an outpost conflict|
|outpostUnbanPlayer|DEV:SGM:GM:EM:|Unban a character for an outpost conflict|
|parry|N/A|Set the defense mode to parry|
|progressMission|DEV:SGM:GM:|Force mission progression with an optional repeat count|
|renameGuild|DEV:SGM:GM:EM:|Rename a guild|
|renamePlayer|DEV:SGM:GM:EM:|Rename a player|
|renamePlayerForEvent|DEV:SGM:EM:EG:|Temporarily rename a player for an event|


|Command|Privileges|Description|
|:----|:----|:----|
|resetPowerFlags|DEV:SGM:GM:|Reset the ineffective aura and power flags for a character|
|respawnAfterDeath|N/A|Respawn after death at a valid re-spawn point|
|resurrected|N/A|Resurrect a player by giving them some energy|
|root|DEV:SGM:GM:EM:VG:SG:|Root a player for a certain amount of time|
|saveToPDR|DEV:SGM:|Save a character to a binary PDR file|
|saveToXML|DEV:SGM:|Save a character to an XML file|
|setEventFaction|DEV:SGM:GM:|Set the event faction of a player|
|setGMGuild|DEV:SGM:GM:|Set the current GM guild|
|setGuildChargePoint|DEV:SGM:GM:EM:|Set the charge points of a guild|
|setGuildDescription|DEV:SGM:GM:EM:|Set the description of a guild|
|setGuildLeader|DEV:SGM:GM:EM:|Set the leader of a guild|
|setGuildMemberGrade|DEV:SGM:GM:EM:|Set the grade of a guild member|
|setGuildMessage|N/A|Set the guild message of the day|


|Command|Privileges|Description|
|:----|:----|:----|
|setItemSapLoad|DEV:SGM:GM:EM:|Set an item's sap load|
|setPosFlag|DEV:SGM:GM:EM:|Set a position flag|
|setPvPTag|N/A|Set a player character's PvP tag to true or false|
|setSkillsToMaxValue|DEV:SGM:GM:EM:|Set a player's skills to their maximum value|
|showCSR|DEV:SGM:GM:VG:SG:G:EM:EG:|Show the CSR title if the player is a CSR|
|showFBT|DEV:SGM:GM:EM:|Show the Focus Beta Tester title if the player is an FBT|
|startEvent|DEV:SGM:GM:|Start an event with the given name|
|stopEvent|DEV:SGM:GM:EM:|Stop a previously started event|
|stopMonitorMissions|DEV:SGM:GM:|Stop monitoring missions for the given player|
|summon|DEV:SGM:GM:VG:SG:EM:|Summon a player in front of the CSR|
|targetInfos|DEV:SGM:GM:EM:|Display information on the target|
|teamInvite|N/A|Send a team invite to a player character|
|teleport|DEV:SGM:GM:VG:SG:G:OBSERVER:EM:EG:|Teleport the CSR in front of a player|
|tpPosFlag|DEV:SGM:GM:VG:SG:G:EM:EG:|Teleport a player to a position flag|


|Command|Privileges|Description|
|:----|:----|:----|
|universe|DEV:SGM:GM:EM:|Enable or disable universe chat mode|
|unmute|DEV:SGM:GM:EM:VG:SG:|Unmute a muted user|
|unmuteUniverse|DEV:SGM:GM:EM:VG:SG:|Unmute the universe channel|
|unroot|DEV:SGM:GM:EM:VG:SG:|Stop rooting a player|
|updateGuildMembersList|DEV:SGM:GM:|Update the guild member list for members|
|validateRespawnPoint|N/A|Validate a respawn point for a player|
|setPvpClan|DEV:|Choose a clan for player versus player combat|
|summonPet|N/A|Allow a player to summon their pet once|
|allowSummonPet|DEV:SGM:GM:|Authorize a player to summon their pet once per pet|
|displayShopSelector|DEV:SGM:|Display a shop selector for a non-playable character|
|addFactionAttackableToTarget|DEV:|Add the possibility for a player to attack the target for a specified faction|
|forceMissionProgress|DEV:|Force mission step progression (for debug purposes only)|
|savePlayerActiveChar|DEV:SGM:|Save a player's active character with a specified filename for backup in a specific situation or context|
|reloadPlayer|DEV:SGM:|Set the next filename used for loading a character (must be offline and logged in later) or reload an online character to a previous backup or with a specified filename|
|farTPPush|DEV:SGM:GM:VG:SG:|Teleport to a specific session|
|farTPReturn|DEV:SGM:GM:VG:SG:|Teleport back to the previous session|
|characterMissionDump|DEV:SGM:GM:|Dump the mission list for a character|
|removeMission|DEV:SGM:GM:|Remove a mission from a character|
|addMission|DEV:SGM:GM:|Add a mission to a character|

<!-- The following are variables, but they really work the same as commands, just the parameter is optional and will change the variable if set. (These are not related to the variables changed by setVar!) Just organize them next to the command tables so they're easier to find where they're needed. -->

|Variable|Privileges|Description|
|:----|:----|:----|
|Aggro|DEV:SGM:GM:VG:SG:EM:EG:|Enable or disable mob aggro for a player|
|CreateCharacterStartSkillsValue|DEV:SGM:GM:EM:|Get or set the starting skill values, skill points, and money for a character creation|
|FBT|DEV:SGM:GM:VG:EM:|Set or unset a player as a Focus Beta Tester|
|God|DEV:SGM:GM:EM:|Enable or disable God mode, which makes a player invulnerable to normal attacks|
|Invulnerable|DEV:SGM:GM:EM:|Enable or disable invulnerability to all attacks|
|ShowFactionChannels|DEV:SGM:GM:VG:SG:G:|Get or set whether to show or hide faction channels for moderation|
|HP|DEV:SGM:GM:EM:|Get or set the current hit points of a player|
|MaxHP|DEV:SGM:GM:EM:|Get or set the maximum hit points of a bot|
|Invisible|DEV:SGM:GM:VG:SG:EM:EG:|Get or set whether a player is invisible or visible to others|
|Money|DEV:SGM:GM:EM:|Get or set the amount of money a player has|
|Name|DEV:SGM:GM:EM:|Get or set the name of a player|
|Position|DEV:SGM:GM:VG:PR:OBSERVER:EM:EG:|Get or set the position of a player or bot, or teleport a player to their home location|
|Priv|DEV:|Get or set the privilege level of a user|
|PriviledgePVP|DEV:SGM:GM:EM:EG:|Enable or disable PVP on a character|
|RyzomDate|DEV:SGM:GM:|Get the current Ryzom date|
|RyzomTime|DEV:SGM:GM:|Get the current Ryzom time.

---
---
---
---

MOVE THE FOLLOWING TO NEW PAGES SPECIFIC FOR PARAMETERS

---
---
---
---

# changeVar

Change a variable of a player: `changeVar <var> <val>`

## Variables

* SpeedVariationModifier
* MeleeAttackModifierOnSelf
* MeleeAttackModifierOnEnemy
* RangeAttackModifierOnSelf
* AttackModifierOnSelf
* RangeAttackModifierOnEnemy
* MagicCastingModifierOnSelf
* MagicCastingModifierOnEnemy
* ChanceToFailStrategy
* ChanceToFailSpell
* ChanceToFailFaber
* ChanceToFailHarvest
* ChanceToFailTracking
* MeleeAttackSlow
* MeleeSlashingDamageArmor
* MeleeBluntDamageArmor
* MeleePiercingDamageArmor
* MeleeDamageModifierFactor
* RangeDamageModifierFactor
* CreatureMeleeTakenDamageFactor
* CreatureRangeTakenDamageFactor
* CombatBrickLatencyMultiplier
* MagicBrickLatencyMultiplier
* ArmorQualityModifier
* WeaponQualityModifier
* ArmorAbsorbtionMultiplier

### Example

```
/a changeVar SpeedVariationModifier 150
```

## Characteristics prefixes

* Base
* Max
* Modifier
* Current

## Characteristics

* Constitution _(HP max)_
* Metabolism _(HP regen)_
* Intelligence _(Sap max)_
* Wisdom _(Sap regen)_
* Strength _(Stamina max)_
* WellBalanced _(Stamina regen)_
* Dexterity _(Focus max)_
* Will _(Focus regen)_

### Example

```
/a changeVar BaseConstitution 1000
```

## Score prefixes

* Base
* Max
* Modifier
* Current

## Scores

* HitPoints
* Stamina
* Sap
* Focus

### Example

```
/a changeVar BaseHitPoints 100000
```

## Skill prefixes

* Current
* Base
* Modifier

## Skills
Each skill is listed internally as a shorthand abbreviation. Below are graphs that depict each skill tree to their fullest extent. They are sorted in alphabetical order from left to right, with numeric characters taking priority.

**Abbreviation Schema**
Each abbreviation starts with the letter "S." This simply means "skill."

There are three common suffix that a skill can have. These are "A" for advanced, "E" for expert, or "M" for master. i.e. SCAHBEM  for (**S**kill) **C**rafting **A**rmor **H**eavy **B**oots (**E**xpert) **M**aster.

As you may have noticed, despite being the master skill, which is the final tier, it still contains the expert tag. This is required to maintain proper progression of skill trees. However, not every skill has an "advanced" suffix, instead being replaced by another descriptor such as "Boots," as shown in the above example. Regardless, all trees eventually have an "expert\*" and "master" tag.

\*Except the Fight tree in general. They split at the advanced *and* the expert tier and may have descriptive abbreviations instead of the common suffixes. i.e. SFM2SSM (**S**kill) **F**ight **M**elee **2**(Handed) **S**lashing **S**word **M**aster

### Craft
@startuml
!pragma layout smetana

label SC
label "SCA (Armor)"
label SCAH
label SCAHB
label SCAHBE
label SCAHBEM
label SCAHG
label SCAHGE
label SCAHGEM
label SCAHH
label SCAHHE
label SCAHHEM
label SCAHP
label SCAHPE
label SCAHPEM
label SCAHS
label SCAHSE
label SCAHSEM
label SCAHV
label SCAHVE
label SCAHVEM
label SCAL
label SCALB
label SCALBE
label SCALBEM
label SCALG
label SCALGE
label SCALGEM
label SCALP
label SCALPE
label SCALPEM
label SCALS
label SCALSE
label SCALSEM
label SCALV
label SCALVE
label SCALVEM
label SCAM
label SCAMB
label SCAMBE
label SCAMBEM
label SCAMG
label SCAMGE
label SCAMGEM
label SCAMP
label SCAMPE
label SCAMPEM
label SCAMS
label SCAMSE
label SCAMSEM
label SCAMV
label SCAMVE
label SCAMVEM
label SCAS
label SCASB
label SCASBE
label SCASBEM
label SCASS
label SCASSE
label SCASSEM

label "SCJ (Jewels)"
label SCJA
label SCJAA
label SCJAAE
label SCJAAEM
label SCJB
label SCJBA
label SCJBAE
label SCJBAEM
label SCJD
label SCJDA
label SCJDAE
label SCJDAEM
label SCJE
label SCJEA
label SCJEAE
label SCJEAEM
label SCJP
label SCJPA
label SCJPAE
label SCJPAEM
label SCJR
label SCJRA
label SCJRAE
label SCJRAEM

label "SCM (Melee)"
label SCM1
label SCM1A
label SCM1AE
label SCM1AEM
label SCM1D
label SCM1DE
label SCM1DEM
label SCM1M
label SCM1ME
label SCM1MEM
label SCM1P
label SCM1PE
label SCM1PEM
label SCM1S
label SCM1SE
label SCM1SEM
label SCM1T
label SCM1TE
label SCM1TEM
label SCM2
label SCM2A
label SCM2AE
label SCM2AEM
label SCM2M
label SCM2ME
label SCM2MEM
label SCM2P
label SCM2PE
label SCM2PEM
label SCM2S
label SCM2SE
label SCM2SEM
label SCMC
label SCMCA
label SCMCAE
label SCMCAEM

label "SCR (Range)"
label SCR1
label SCR1P
label SCR1PE
label SCR1PEM
label SCR2
label SCR2A
label SCR2AE
label SCR2AEM
label SCR2L
label SCR2LE
label SCR2LEM
label SCR2R
label SCR2RE
label SCR2REM
SC -d-> "SCA (Armor)"
SC -d-> "SCJ (Jewels)"
SC -d-> "SCM (Melee)"
SC -d-> "SCR (Range)"
"SCA (Armor)" -d-> SCAH
SCAH -d-> SCAHB
SCAHB -d-> SCAHBE
SCAHBE -d-> SCAHBEM
SCAH -d-> SCAHG
SCAHG -d-> SCAHGE
SCAHGE -d-> SCAHGEM
SCAH -d-> SCAHH
SCAHH -d-> SCAHHE
SCAHHE -d-> SCAHHEM
SCAH -d-> SCAHP
SCAHP -d-> SCAHPE
SCAHPE -d-> SCAHPEM
SCAH -d-> SCAHS
SCAHS -d-> SCAHSE
SCAHSE -d-> SCAHSEM
SCAH -d-> SCAHV
SCAHV -d-> SCAHVE
SCAHVE -d-> SCAHVEM
"SCA (Armor)" -----d-> SCAL
SCAL -d-> SCALB
SCALB -d-> SCALBE
SCALBE -d-> SCALBEM
SCAL -d-> SCALG
SCALG -d-> SCALGE
SCALGE -d-> SCALGEM
SCAL -d-> SCALP
SCALP -d-> SCALPE
SCALPE -d-> SCALPEM
SCAL -d-> SCALS
SCALS -d-> SCALSE
SCALSE -d-> SCALSEM
SCAL -d-> SCALV
SCALV -d-> SCALVE
SCALVE -d-> SCALVEM
"SCA (Armor)" -----d-> SCAM
SCAM -d-> SCAMB
SCAMB -d-> SCAMBE
SCAMBE -d-> SCAMBEM
SCAM -d-> SCAMG
SCAMG -d-> SCAMGE
SCAMGE -d-> SCAMGEM
SCAM -d-> SCAMP
SCAMP -d-> SCAMPE
SCAMPE -d-> SCAMPEM
SCAM -d-> SCAMS
SCAMS -d-> SCAMSE
SCAMSE -d-> SCAMSEM
SCAM -d-> SCAMV
SCAMV -d-> SCAMVE
SCAMVE -d-> SCAMVEM
"SCA (Armor)" -d-----> SCAS
SCAS -d-> SCASB
SCASB -d-> SCASBE
SCASBE -d-> SCASBEM
SCAS -d-> SCASS
SCASS -d-> SCASSE
SCASSE -d-> SCASSEM

"SCJ (Jewels)" -d-> SCJA
SCJA -d-> SCJAA
SCJAA -d-> SCJAAE
SCJAAE -d-> SCJAAEM
"SCJ (Jewels)" -d-> SCJB
SCJB -d-> SCJBA
SCJBA -d-> SCJBAE
SCJBAE -d-> SCJBAEM
"SCJ (Jewels)" -d-> SCJD
SCJD -d-> SCJDA
SCJDA -d-> SCJDAE
SCJDAE -d-> SCJDAEM
"SCJ (Jewels)" -d-> SCJE
SCJE -d-> SCJEA
SCJEA -d-> SCJEAE
SCJEAE -d-> SCJEAEM
"SCJ (Jewels)" -d-> SCJP
SCJP -d-> SCJPA
SCJPA -d-> SCJPAE
SCJPAE -d-> SCJPAEM
"SCJ (Jewels)" -d-> SCJR
SCJR -d-> SCJRA
SCJRA -d-> SCJRAE
SCJRAE -d-> SCJRAEM

"SCM (Melee)" -----d-> SCM1
SCM1 -d-> SCM1A
SCM1A -d-> SCM1AE
SCM1AE -d-> SCM1AEM
SCM1 -d-> SCM1D
SCM1D -d-> SCM1DE
SCM1DE -d-> SCM1DEM
SCM1 -d-> SCM1M
SCM1M -d-> SCM1ME
SCM1ME -d-> SCM1MEM
SCM1 -d-> SCM1P
SCM1P -d-> SCM1PE
SCM1PE -d-> SCM1PEM
SCM1 -d-> SCM1S
SCM1S -d-> SCM1SE
SCM1SE -d-> SCM1SEM
SCM1 -d-> SCM1T
SCM1T -d-> SCM1TE
SCM1TE -d-> SCM1TEM
"SCM (Melee)" -d-----> SCM2
SCM2 -d-> SCM2A
SCM2A -d-> SCM2AE
SCM2AE -d-> SCM2AEM
SCM2 -d-> SCM2M
SCM2M -d-> SCM2ME
SCM2ME -d-> SCM2MEM
SCM2 -d-> SCM2P
SCM2P -d-> SCM2PE
SCM2PE -d-> SCM2PEM
SCM2 -d-> SCM2S
SCM2S -d-> SCM2SE
SCM2SE -d-> SCM2SEM
"SCM (Melee)" -d-> SCMC
SCMC -d-> SCMCA
SCMCA -d-> SCMCAE
SCMCAE -d-> SCMCAEM

"SCR (Range)" -d-> SCR1
SCR1 -d-> SCR1P
SCR1P -d-> SCR1PE
SCR1PE -d-> SCR1PEM
"SCR (Range)" -d-> SCR2
SCR2 -d-> SCR2A
SCR2A -d-> SCR2AE
SCR2AE -d-> SCR2AEM
SCR2 -d-> SCR2L
SCR2L -d-> SCR2LE
SCR2LE -d-> SCR2LEM
SCR2 -d-> SCR2R
SCR2R -d-> SCR2RE
SCR2RE -d-> SCR2REM
@enduml

**Armor Craft (SCA)**
- SCAH = Heavy Armor
- SCAL = Light Armor
- SCAM = Medium Armor
- SCAS = Shield/Buckler

*.: Advanced Tier: Armor Pieces (See Bolded)*
- SCA***B**: Boots
- SCA***G**: Gloves
- SCAH**H**: Helmet (Heavy Armor Only)
- SCA***P**: Pants
- SCA***S**: Sleeves
- SCA***V**: Vest

\*Can apply to any armor.

*.: Advanced Tier: Other*
- SCASB: Buckler
- SCASS: Large Shields

**Jewel Craft (SCJ)**
- SCJA: Anklet
- SCJB: Bracelet
- SCJD: Diadem
- SCJE: Earring
- SCJP: Pendant
- SCJR: Ring

**Melee Craft (SCM)**
- SCM1: 1 Handed Melee
- SCM2: 2 Handed Melee
- SCMC: Close Combat Melee

*.:Advanced Tiers*
- SCM1A: 1H Axe
- SCM1D: Dagger\*
- SCM1M: 1H Mace
- SCM1P: Spear
- SCM1S: 1H Sword
- SCM1T: Staff
- SCM2A: 2H Axe
- SCM2M: 2H Mace
- SCM2P: Pike
- SCM2S: 2H Sword
- SCMCA: Amps\*\*

\*Daggers utilize 1H crafted instead of Close Combat, unlike their fight tree.
\*\* "Advanced Magic Amplifier Crafting" in game.

**Range Craft (SCR)**
- SCR1: 1H Range
- SCR2: 2H Range

*.:Advanced Tiers*
- SCR1P: Pistol\*
- SCR2A: Autolauncher
- SCR2L: Launcher
- SCR2R: Rifle\*
\*Both pistol and rifle trees also include bowpistol and bowrifle, respectively.

### Fight

@startuml
!pragma layout smetana

label SF
label SFM
label SFM1
label SFM1B
label SFM1BM
label SFM1BMM
label SFM1BS
label SFM1BSM
label SFM1P
label SFM1PS
label SFM1PSM
label SFM1S
label SFM1SA
label SFM1SAM
label SFM1SS
label SFM1SSM
label SFM2
label SFM2B
label SFM2BM
label SFM2BMM
label SFM2P
label SFM2PP
label SFM2PPM
label SFM2S
label SFM2SA
label SFM2SAM
label SFM2SS
label SFM2SSM
label SFMC
label SFMCA
label SFMCAD
label SFMCADM
label SFMCAH
label SFMCAHM
label SFR
label SFR1
label SFR1A
label SFR1AP
label SFR1APM
label SFR2
label SFR2A
label SFR2AA
label SFR2AAM
label SFR2AL
label SFR2ALM
label SFR2AR
label SFR2ARM
SF -d-> SFM
SFM -d-> SFM1
SFM1 -d-> SFM1B
SFM1B -d-> SFM1BM
SFM1BM -d-> SFM1BMM
SFM1B -d-> SFM1BS
SFM1BS -d-> SFM1BSM
SFM1 -d-> SFM1P
SFM1P -d-> SFM1PS
SFM1PS -d-> SFM1PSM
SFM1 -d-> SFM1S
SFM1S -d-> SFM1SA
SFM1SA -d-> SFM1SAM
SFM1S -d-> SFM1SS
SFM1SS -d-> SFM1SSM
SFM -d-> SFM2
SFM2 -d-> SFM2B
SFM2B -d-> SFM2BM
SFM2BM -d-> SFM2BMM
SFM2 -d-> SFM2P
SFM2P -d-> SFM2PP
SFM2PP -d-> SFM2PPM
SFM2 -d-> SFM2S
SFM2S -d-> SFM2SA
SFM2SA -d-> SFM2SAM
SFM2S -d-> SFM2SS
SFM2SS -d-> SFM2SSM
SFM -d-> SFMC
SFMC -d-> SFMCA
SFMCA -d-> SFMCAD
SFMCAD -d-> SFMCADM
SFMCA -d-> SFMCAH
SFMCAH -d-> SFMCAHM
SF -d-> SFR
SFR -d-> SFR1
SFR1 -d-> SFR1A
SFR1A -d-> SFR1AP
SFR1AP -d-> SFR1APM
SFR -d-> SFR2
SFR2 -d-> SFR2A
SFR2A -d-> SFR2AA
SFR2AA -d-> SFR2AAM
SFR2A -d-> SFR2AL
SFR2AL -d-> SFR2ALM
SFR2A -d-> SFR2AR
SFR2AR -d-> SFR2ARM
@enduml

**Melee Fight (SFM)**
- SFM1: 1H Melee
- SFM2: 2H Melee
- SFMC: Close Combat

*.:Advanced Tier*
- SFM1B: 1H Smashing
- SFM1P: 1H Piercing
- SFM1S: 1H Slashing

- SFM2B: 2H Smashing
- SFM2P: 2H Piercing
- SFM2S: 2H Slashing

- SFMCA: Advanced Close Combat

*.:Expert Tier*
- SFM1BM: 1H Mace
- SFM1BS: Staff
- SFM1PS: Spear
- SFM1SA: 1H Axe
- SFM1SS: 1H Sword
- SFM2BM: 2H Mace
- SFM2PP: Pike
- SFM2SA: 2H Axe
- SFM2SS: 2H Sword
- SFMCAD: Daggers
- SFMCAH: Hand to Hand

**Range Fight (SFR)**
- SFR1: 1H Ranged
- SFR2: 2H Ranged

*.:Advanced Tier*
- SFR1A: Advanced 1H Ranged
- SFR2A: Advanced 2H Ranged

*.:Expert Tier*
- SFR1AP: Pistol\*
- SFR2AA: Autolauncher
- SFR2AL: Launcher
- SFR2AR: Rifle\*
\* Also includes Bowpistol and Bowrifle, respectively.

### Harvest

@startuml
!pragma layout smetana
label SH
label SHF
label SHFD
label SHFDA
label SHFDAE
label SHFDAEM
label SHFF
label SHFFA
label SHFFAE
label SHFFAEM
label SHFJ
label SHFJA
label SHFJAE
label SHFJAEM
label SHFL
label SHFLA
label SHFLAE
label SHFLAEM
label SHFP
label SHFPA
label SHFPAE
label SHFPAEM
SH -d-> SHF
SHF -d-> SHFD
SHFD -d-> SHFDA
SHFDA -d-> SHFDAE
SHFDAE -d-> SHFDAEM
SHF -d-> SHFF
SHFF -d-> SHFFA
SHFFA -d-> SHFFAE
SHFFAE -d-> SHFFAEM
SHF -d-> SHFJ
SHFJ -d-> SHFJA
SHFJA -d-> SHFJAE
SHFJAE -d-> SHFJAEM
SHF -d-> SHFL
SHFL -d-> SHFLA
SHFLA -d-> SHFLAE
SHFLAE -d-> SHFLAEM
SHF -d-> SHFP
SHFP -d-> SHFPA
SHFPA -d-> SHFPAE
SHFPAE -d-> SHFPAEM
@enduml

**Foraging (SHF)**
- SHFD: Desert
- SHFF: Forest
- SHFJ: Jungle
- SHFL: Lakes
- SHFP: Prime Roots

Trees do not split further.

### Magic

@startuml
!pragma layout smetana

label SM
label SMD
label SMDA
label SMDAA
label SMDAAE
label SMDAAEM
label SMDH
label SMDHA
label SMDHAE
label SMDHAEM
label SMO
label SMOA
label SMOAA
label SMOAAE
label SMOAAEM
label SMOE
label SMOEA
label SMOEAE
label SMOEAEM
SM -d-> SMD
SMD -d-> SMDA
SMDA -d-> SMDAA
SMDAA -d-> SMDAAE
SMDAAE -d-> SMDAAEM
SMD -d-> SMDH
SMDH -d-> SMDHA
SMDHA -d-> SMDHAE
SMDHAE -d-> SMDHAEM
SM -d-> SMO
SMO -d-> SMOA
SMOA -d-> SMOAA
SMOAA -d-> SMOAAE
SMOAAE -d-> SMOAAEM
SMO -d-> SMOE
SMOE -d-> SMOEA
SMOEA -d-> SMOEAE
SMOEAE -d-> SMOEAEM
@enduml

**Defensive Magic (SMD)**
- SMDA: Defensive Affliction
- SMDH: Standard Healing Magic

**Offensive Magic (SMO)**
- SMOA: Offensive Affliction
- SMOE: Elemental Magic

Trees do not split further.

## Commands

- /a setFamePlayer <Faction> <desiredFame>
  
### Example 

- Target yourself: /a setFamePlayer Karavan 50
  

