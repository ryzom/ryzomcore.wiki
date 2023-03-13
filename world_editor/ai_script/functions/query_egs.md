---
title: Query EGS
description: 
published: true
date: 2023-03-13T02:39:10.627Z
tags: 
editor: markdown
dateCreated: 2023-03-13T02:39:10.627Z
---

# queryEgs

The **queryEgs** native AI script function sends a query message to EGS to get information about a player. The function has two versions that differ in the number of arguments.

Answer is asynchronous so we have to indicate a group and a user event that will be triggered when the answer will come back to AIS.

## Syntax

```c
()queryEgs(botIndex: s, query: s, queryParam: s, groupThatWillBeTriggered: c, idOfTheUserEvent: f, msgId: s) // queryEgs_ssscfs_
()queryEgs(botIndex: s, query: s, groupThatWillBeTriggered: c, idOfTheUserEvent: f, msgId: s) // queryEgs_sscfs_
```

## Arguments

* **botIndex** *(string)*: The position of the bot in the group.
* **query** *(string)*: The type of query to be sent. Possible queries are "Name", "Hp", "MaxHp", "RatioHp", "Sap", "MaxSap", "RatioSap", "Focus", "MaxFocus", "RatioFocus", "Stamina", "MaxStamina", "RatioStamina", "BestSkillLevel", "KnowBrick", "IsInInventory", and "Target".
* **queryParam** *(string, optional)*: The parameter of the query. This should be a .creature for "IsInInventory", a .sbrick for "KnowBrick", or a bot entity ID for "Target". This argument is optional in the version 2 of the function.
* **groupThatWillBeTriggered** *(context)*: The group that will receive a user event when the answer comes.
* **idOfTheUserEvent** *(float)*: The number of the user event that will be triggered.
* **msgId** *(string)*: The ID of the message.