---
title: AI Action Self
description: 
published: true
date: 2023-03-16T23:05:07.212Z
tags: 
editor: markdown
dateCreated: 2023-03-16T22:21:08.339Z
---

# aiActionSelf

The **aiActionSelf** native AI script function triggers an AI action, defined by its sheet name, on the bot itself, allowing the bot to perform various actions such as auras and self heal.

## Syntax

```c
()aiActionSelf(actionSheetId: s)
```

## Arguments

* **actionSheetId** *(string)*: The sheet name of the action to trigger.

## Example

```c
()aiActionSelf("defensive_aura.aiaction");
```

This example code triggers the AI action with the sheet name "defensive\_aura.aiaction" on the bot itself.