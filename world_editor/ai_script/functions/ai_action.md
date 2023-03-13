---
title: AI Action
description: 
published: true
date: 2023-03-13T03:06:05.923Z
tags: 
editor: markdown
dateCreated: 2023-03-13T03:06:02.693Z
---

# aiAction

The **aiAction** native AI script function triggers an AI action, defined by its sheet name, on the current target, allowing the bot to perform various actions such as attacking, healing, or casting spells.

## Syntax

```c
()aiAction(actionSheetId: s)
```

## Arguments

* **actionSheetId** *(string)*: The sheet name of the action to be triggered.

## Examples

```c
// Trigger the "kick his ass" AI action
()aiAction("kick_his_ass.aiaction");
```
