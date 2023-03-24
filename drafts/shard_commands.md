---
title: Shard Commands
description: 
published: true
date: 2023-03-24T22:03:44.678Z
tags: 
editor: markdown
dateCreated: 2020-04-16T06:28:26.363Z
---

This reference guide contains a list of shard commands in Ryzom Core, along with their syntax, arguments, and usage for both players and administrators.

To use the commands in-game, make sure your account is flagged with the appropriate privileges. You can then use the following chat commands depending on your target: 
- On yourself: `/a <Command>` 
- On your target: `/b <Command>` 
- On someone else: `/c <TargetName> <Command>`

If you want to grant full developer privileges to your account, you can do so by adding `:DEV:` to the `Privilege` column of your account in the `user` table of your `nel` database. Execute the following SQL query, replacing `UId=1` with your account's actual `UId` value in the database:

```sql
UPDATE USER SET Privilege=':DEV:' WHERE UId=1;
```

<!--

Here are some suggested headings to split the table into multiple tables for easier navigation: 
1. **Player and Guild Management** 
- addGuildMember, addGuildXp, addSkillPoints, addXPToSkill, changeHairCut, changeMode, changeVar, checkTargetSP, clearEventFaction, clearFriendsList, clearGuildMessage, clearIgnoreList, clearIsFriendOfList, createItemInBag, createItemInInv, createItemInTmpInv, createNamedItemInBag, createFullArmorSet, getEventFaction, giveRespawnPoint, guildInvite, guildMOTD, ignoreTells, infos, killMob, learnAllBricks, learnAllForagePhrases, learnAllPhrases, learnBrick, unlearnBrick, learnPhrase, listGuildMembers, renameGuild, renamePlayer, renamePlayerForEvent, resetPowerFlags, setEventFaction, setGMGuild, setGuildChargePoint, setGuildDescription, setGuildLeader, setGuildMemberGrade, setGuildMessage, setItemSapLoad, setPvPTag, setSkillsToMaxValue, showCSR, showFBT, startEvent, stopEvent, targetInfos, teamInvite, updateGuildMembersList, validateRespawnPoint, setPvpClan, summonPet, allowSummonPet, addFactionAttackableToTarget, savePlayerActiveChar, reloadPlayer 
2. **Teleportation and Positioning** 
- addPosFlag, delPosFlag, dismiss, listPosFlags, loadFromPDR, loadFromXML, lPosFlags, teleport, tpPosFlag, farTPPush, farTPReturn 
3. **Chat and Communication** 
- broadcast, mute, muteUniverse, motd, universe, unmute, unmuteUniverse 
4. **Missions and Quests** 
- failMission, forceTargetToDie, monitorMissions, progressMission, stopMonitorMissions, forceMissionProgress, characterMissionDump, removeMission, addMission 
5. **Event Management** 
- displayForageRM, displayInfosOnTarget, dodge, execPhrase, executeSabrinaPhrase, parry, resurrected, root, saveToPDR, saveToXML, setPosFlag, unroot 
6. **Outpost Management** 
- outpostBanGuild, outpostBanPlayer, outpostUnbanGuild, outpostUnbanPlayer 
7. **NPC and Shop Management** 
- displayShopSelector

Certainly! Here's a revised version with Player and Guild Management split into more categories: 
1. Player Management
- Character Information
- Inventory and Items
- Skills and Abilities
- Teleportation and Movement
- Muting and Unmuting 
2. Guild Management
- Guild Information
- Guild Members
- Guild Settings and Configuration

Here are the commands organized under the revised categories: 
1. Player Management 
- Character Information
- infos
- targetInfos
- displayInfosOnTarget
- checkTargetSP
- monitorMissions
- stopMonitorMissions
- characterMissionDump
- logXpGain 
- Inventory and Items
- createItemInBag
- createItemInInv
- createItemInTmpInv
- createNamedItemInBag
- createFullArmorSet
- setItemSapLoad 
- Skills and Abilities
- learnAllBricks
- learnAllForagePhrases
- learnAllPhrases
- learnBrick
- unlearnBrick
- learnPhrase
- setSkillsToMaxValue
- addSkillPoints
- addXPToSkill 
- Teleportation and Movement
- teleport
- tpPosFlag
- summon
- dismiss
- root
- unroot 
- Muting and Unmuting
- mute
- unmute
- muteUniverse
- unmuteUniverse
- ignoreTells 
2. Guild Management 
- Guild Information
- listGuildMembers
- getEventFaction 
- Guild Members
- addGuildMember
- setGuildLeader
- setGuildMemberGrade
- guildInvite
- updateGuildMembersList 
- Guild Settings and Configuration
- renameGuild
- setGuildDescription
- setGuildMessage
- clearGuildMessage
- guildMOTD
- setGuildChargePoint
- addGuildXp

-->

# Commands (to be sorted)

|Command|Privileges|Description|
|--- |--- |--- |
|addGuildMember|DEV:SGM:GM:EM:|Add a new member to a guild: `<guild name> <member name>`|
|addGuildXp|DEV:SGM:GM:EM:|Add xp to a guild: `<guild name> <xp (positive or negative)>`|
|addPetAnimal|DEV:SGM:GM:EM:|Add pet animal to character: `<PetTicket>`|
|addPosFlag|DEV:SGM:GM:EM:|Add a new position flag: `<flag name>`|
|addSkillPoints|DEV:SGM:GM:EM:|Add skill points of given type (Fight=0, Magic=1, Craft=2, Harvest=3): <SP type [0..3]> `<nb SP>`|
|addXPToSkill|DEV:SGM:GM:EM:|Gain experience in the given skill: `<xp> <skill> [<count>]`|
|broadcast|DEV:SGM:GM:EM:VG:|Broadcast a message: `[repeat=<num repeat> or during=<time in seconds>] [every=<delay in secondes>] <message>`|
|changeHairCut|DEV:SGM:GM:EM:|Change the haircut of a player: `<sheet name>`|
|changeMode|DEV:SGM:GM:|Change mode of a player: `<mode>`|
|changeVar|DEV:SGM:GM:|Change a variable of a player: `<var> <val>`|
|checkTargetSP|DEV:SGM:GM:|Check target player skill points|
|clearEventFaction|DEV:SGM:GM:|Clear the event faction of player: `<player name>`|
|clearFriendsList|DEV:SGM:GM:|Clear the friend list of a player|
|clearGuildMessage|N/A|Clear the guild message of the day|
|clearIgnoreList|DEV:SGM:GM:|Clear the ignore list of a player|
|clearIsFriendOfList|DEV:SGM:GM:|Clear the "is friend of" list of a player|
|createItemInBag|DEV:SGM:GM:EM:|Create an item and put it in the player bag: `<sheetId>/<sheetName> <quantity> <quality>`|
|createItemInInv|DEV:|Create an item and put it in the given player inventory: `<invId> <sheetId>/<sheetName> <quantity> <quality>`|
|createItemInTmpInv|DEV:SGM:GM:EM:|Create an item and put it in the player temp inventory: `<sheetId>/<sheetName> <quantity> <quality>`|
|createNamedItemInBag|DEV:SGM:|Create a named item and put it in the player bag: `<item name> [<quantity>]`|
|createFullArmorSet|DEV:SGM:GM:EM:|Create and equip player with chosen full armor set: `<race (fyros/matis/zorai/tryker)> <type (light/medium/heavy)> <quality>`|
|delPosFlag|DEV:SGM:GM:EM:|Delete a position flag: `<flag name>`|
|dismiss|DEV:SGM:GM:VG:SG:EM:EG:|Teleport a player back to its former position (before last call to summonPlayer): `<player name>`|
|displayForageRM|DEV:SGM:GM:EM:|Display forageable raw materials near by or at the exact position of a player: `<exactPos=1> <extendedInfo=0>`|
|displayInfosOnTarget|DEV:SGM:GM:EM:|Display infos on entity target|
|dodge|N/A|Set the defense mode to dodge|
|execPhrase|DEV:SGM:GM:|Execute a phrase with given bricks: `<cyclic 0/1> [<brick ids>...]`|
|executeSabrinaPhrase|DEV:SGM:GM:|Execute a sabrina phrase: `<cyclic 0/1> <phraseId>`|
|failMission|DEV:SGM:GM:|Force mission failure: `<mission idx>`|
|forceTargetToDie|DEV:SGM:GM:|Force entity target to die|
|getEventFaction|DEV:SGM:GM:|Get the event faction of player: `<player name>`|
|giveRespawnPoint|DEV:SGM:GM:|Give a respawn  point to a player: `<respawn point name>`|
|guildInvite|N/A|Send a guild invite to a player character without distance constrainte|
|guildMOTD|N/A|Set the guild message of the day, command effective only for officer and more graded guild members|
|ignoreTells|DEV:SGM:GM:VG:SG:EM:EG:|Ignore incoming tell: `<0/false/1/true>`|
|infos|DEV:SGM:GM:VG:SG:G:EM:EG:|Give info on character (GodMode, Invisible...)|
|killMob|DEV:SGM:GM:EM:EG:|Kill a mob (/b killMob)|
|learnAllBricks|DEV:SGM:GM:EM:|Specified player learns all possible bricks for his skill values|
|learnAllForagePhrases|DEV:SGM:GM:EM:|Learn all forage phrases, begin at specified index: `<index>`|
|learnAllPhrases|DEV:SGM:GM:EM:|Specified player learns all possible phrases for his skill values|
|learnBrick|DEV:SGM:GM:EM:|Specified player learns given brick: `<brick sheet>`|
|unlearnBrick|DEV:SGM:GM:EM:|Specified player unlearns given brick: `<brick sheet>`|
|learnPhrase|DEV:SGM:GM:EM:|Specified player learns a phrase and set it at index knownPhraseIndex: `<phrase Sheet>`|
|listGuildMembers|DEV:SGM:GM:EM:|Display guild members list: `<guild name>`|
|listPosFlags|DEV:SGM:GM:VG:SG:G:EM:EG:|List position flags (long format): `[<radius in meters>]`|
|loadFromPDR|DEV:SGM:|Load a character from a binary PDR file: `<file name>`|
|loadFromXML|DEV:SGM:|Load a character from an XML file: `<file name>`|
|logXpGain|DEV:SGM:GM:|Log or not xp gain infos for specified player: `<on/off>`|
|lPosFlags|DEV:SGM:GM:VG:SG:G:EM:EG:|List position flags (short format): `[<radius in meters>]`|
|monitorMissions|DEV:SGM:GM:|Monitor missions of the given player: `<player name>`|
|motd|DEV:SGM:GM:VG:|Set the current message of the day: `<message to be displayed>`|
|mute|DEV:SGM:GM:EM:VG:SG:|Mute a user: `<player name> <duration>`|
|muteUniverse|DEV:SGM:GM:EM:VG:SG:|Mute the universe channel: `<duration>`|
|outpostBanGuild|DEV:SGM:GM:EM:|Ban a guild for an outpost conflit: `<outpost_id> <guild_name> [<all/atk/def>]`|
|outpostBanPlayer|DEV:SGM:GM:EM:|Ban a character for an outpost conflit: `<outpost_id> <eid> [<all/atk/def>]`|
|outpostUnbanGuild|DEV:SGM:GM:EM:|Unban a guild for an outpost conflit: `<outpost_id> <guild_name> [<all/atk/def>]`|
|outpostUnbanPlayer|DEV:SGM:GM:EM:|Unban a character for an outpost conflit: `<outpost_id> <eid> [<all/atk/def>]`|
|parry|N/A|Set the defense mode to parry|
|progressMission|DEV:SGM:GM:|Force mission progression: `<mission idx> [repeat]`|
|renameGuild|DEV:SGM:GM:EM:|Rename a guild: `<guild name> <new guild name>`|
|renamePlayer|:DEV:SGM:GM:EM:|Rename a player: `<player name> <new playerName>`|
|renamePlayerForEvent|DEV:SGM:EM:EG:|Rename a player temporarily for an event: `<player name> <new playerName>`|
|resetPowerFlags|DEV:SGM:GM:|Reset the ineffective aura and the power flags for given character|
|respawnAfterDeath|N/A|Respawn after death at re-spawn point name, it must be valid (validated by PC and usable): `<Respawn idx>`|
|resurrected|N/A|Another PC resurrect PC by giving some energy: `<Hp> <Sta> <Sap> <Focus>`|
|root|DEV:SGM:GM:EM:VG:SG:|Root a player: `<player name> <time in seconds>`|
|saveToPDR|DEV:SGM:|Save a character to a binary PDR file: `<file name>`|
|saveToXML|DEV:SGM:|Save a character to an XML file: `<file name>`|
|setEventFaction|DEV:SGM:GM:|Set the event faction of player: `<player name> <event faction>`|
|setGMGuild|DEV:SGM:GM:|Set the current GM guild|
|setGuildChargePoint|DEV:SGM:GM:EM:|Set the charge points of a guild: `<guild name> <points>`|
|setGuildDescription|DEV:SGM:GM:EM:|Set a guild description: `<guild name> <new guild description>`|
|setGuildLeader|DEV:SGM:GM:EM:|Set the leader of a guild: `<guild name> <member name>`|
|setGuildMemberGrade|DEV:SGM:GM:EM:|Set the grade of a guild member: `<guild name> <member name> <grade = Member/Officer/HighOfficer/Leader>`|
|setGuildMessage|N/A|Set the guild message of the day: `<message>`|
|setItemSapLoad|DEV:SGM:GM:EM:|Set an item sap load: `<slot index in bag (starts at 0)> <float value>`|
|setPosFlag|DEV:SGM:GM:EM|Set a position flag: `<flag name>`|
|setPvPTag|N/A|Set player character PvP tag to true or false|
|setSkillsToMaxValue|DEV:SGM:GM:EM:|Set player skills to max value|
|showCSR|DEV:SGM:GM:VG:SG:G:EM:EG:|Show CSR title if the player is a CSR|
|showFBT|DEV:SGM:GM:EM:|Show Focus Beta Tester title if the player is a FBT|
|startEvent|DEV:SGM:GM:|Start an event with the given name: `<event name>`|
|stopEvent|DEV:SGM:GM:EM:|Stop previous started event|
|stopMonitorMissions|DEV:SGM:GM:|Stop monitoring missions of the given player|
|summon|DEV:SGM:GM:VG:SG:EM:|Summon a player in front of the CSR: `<player name>`|
|targetInfos|DEV:SGM:GM:EM:|Give infos on the target|
|teamInvite|N/A|Send a team invite to a player character|
|teleport|DEV:SGM:GM:VG:SG:G:OBSERVER:EM:EG:|Teleport the CSR in front of a player: `<player name>`|
|tpPosFlag|DEV:SGM:GM:VG:SG:G:EM:EG:|Teleport a player to a position flag: `<flag name>`|
|universe|DEV:SGM:GM:EM:|Chat in universe mode: `<boolean>`|
|unmute|DEV:SGM:GM:EM:VG:SG:|Unmute a user: `<player name>`|
|unmuteUniverse|DEV:SGM:GM:EM:VG:SG:|Unmute the universe channel|
|unroot|DEV:SGM:GM:EM:VG:SG:|Stop rooting a player: `<player name>`|
|updateGuildMembersList|DEV:SGM:GM:|update guild members list on members clients: `<guild name>`|
|validateRespawnPoint|N/A|Validate re-spawn point: `<Re-spawn point idx>`|
|setPvpClan|DEV:|choose a clan for pvp|
|summonPet|N/A|player can summon it's pet one time only|
|allowSummonPet|DEV:SGM:GM:|autorize player to summon it's pet one time per pet|
|displayShopSelector|DEV:SGM:|display shop selector for a NPC|
|addFactionAttackableToTarget|DEV:|add attackable possibility for player on target for specified faction|
|forceMissionProgress|DEV:|force mission step progression (for debug purpose only)|
|savePlayerActiveChar|DEV:SGM:|save immediatly a player active char, a specific filename can enter for backup a character in specific situation/context|
|reloadPlayer|DEV:SGM:|set next filename used for loading a character (must be offline and log later) or relaod an online character to previous backup or with a specified filename.|
|farTPPush|DEV:SGM:GM:VG:SG:|used to tp on a specific session|
|farTPReturn|DEV:SGM:GM:VG:SG:|used to tp back to your previous session|
|characterMissionDump|DEV:SGM:GM:|Dump mission list for a character|
|removeMission|DEV:SGM:GM:|Remove a mission of a character|
|addMission|DEV:SGM:GM:|add a mission to a character|

# Event Commands

|Command|Privileges|Description|
|--- |--- |--- |
|eventCreateNpcGroup|DEV:SGM:GM:EM:|Create a npc group|
|eventNpcGroupScript|DEV:SGM:GM:EM:|Execute a script on an event npc group|
|eventSetBotName|DEV:SGM:GM:EM:|Set the name of a bot|
|eventSetBotScale|DEV:SGM:GM:EM:|Set the scale of a bot|
|eventSetNpcGroupAggroRange|DEV:SGM:GM:EM:|Set the aggro range of a NPC group|
|eventSetFaunaBotAggroRange|DEV:SGM:GM:EM:|Set the aggro ranges (not hungry, hungry and hunting) of a fauna creature|
|eventResetFaunaBotAggroRange|DEV:SGM:GM:EM:|Reset the aggro range of a fauna creature to sheet values|
|eventSetBotCanAggro|DEV:SGM:GM:EM:|Define if a creature can take aggro for another entity|
|eventSetItemCustomText|DEV:SGM:GM:EM:|Set the custom text of an item. For scroll-like items it's the text displayed in the help window.|
|eventResetItemCustomText|DEV:SGM:GM:EM:|Reset the custom text of an item to an empty string.|
|eventSetBotSheet|DEV:SGM:GM:EM:|Changes the sheet of a bot: <.creature sheet>|
|eventSetBotFaction|DEV:SGM:GM:EM:|Changes the faction of a bot: `<faction name>`|
|eventSetBotFameByKill|DEV:SGM:GM:EM:|Changes the amount of fame earned for bot faction when killing it: `<fame value>`|
|eventSetBotURL|DEV:SGM:GM:EM:|Set the url of a bot|
|eventSetBotURLName|DEV:SGM:GM:EM:|Set the url name of a bot|

# Ryzom Ring Commands

|Command|Privileges|Description|
|--- |--- |--- |
|dssTarget|N/A|ask DSS to perform a GM action on the player's target|

# Variables (to be sorted)

|Command|Privileges|Description|
|--- |--- |--- |
|Aggro|DEV:SGM:GM:VG:SG:EM:EG:|Mobs can aggro a player?|
|CreateCharacterStartSkillsValue|DEV:SGM:GM:EM:|Create character start skills, skill point and money|
|FBT|DEV:SGM:GM:VG:EM:|Is a Focus Beta Tester?|
|God|DEV:SGM:GM:EM:|God mode, invulnerability|
|Invulnerable|DEV:SGM:GM:EM:|Invulnerable mode, invulnerability to all|
|ShowFactionChannels|DEV:SGM:GM:VG:SG:G:|Show faction channel for moderation|
|HP|DEV:SGM:GM:EM:|Hit points of a player|
|MaxHP|DEV:SGM:GM:EM:|Max hit points of a bot|
|Invisible|DEV:SGM:GM:VG:SG:EM:EG:|Invisibility of a player|
|Money|DEV:SGM:GM:EM:|Money of a player|
|Name|DEV:SGM:GM:EM:|Name of a player|
|Position|DEV:SGM:GM:VG:PR:OBSERVER:EM:EG:|Position of a player (in meters) `<posx>,<posy>[,<posz>]] / <bot name> / <player name> / home`|
|Priv|DEV:|User privilege|
|PriviledgePVP|DEV:SGM:GM:EM:EG:|Turns PVP on/off on character (blame coder for typo)|
|RyzomDate|DEV:SGM:GM:|Current ryzom date|
|RyzomTime|DEV:SGM:GM:|Current ryzom time|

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
  

