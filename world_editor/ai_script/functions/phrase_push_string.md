---
title: Phrase Push String
description: 
published: true
date: 2023-03-12T19:53:50.411Z
tags: 
editor: markdown
dateCreated: 2023-03-12T19:53:50.411Z
---

# phrasePushString

The phrasePushString AI script function is used to push a value as a string on the parameter stack used by the `()phraseEndSystemMsg(f, s, s)`, `()phraseEndNpcMsg(f, s, s)`, and `()phraseEndSystemMsg(f, s, s)` functions.

## Syntax

```c
phrasePushString(paramType: s, value: s) // phrasePushString_ss_
```

## Arguments

* **paramType** *(string)*: The type of the parameter.
* **value** *(string)*: The value of the parameter.

## Input types

The input value can be of the following types:

Input as a number:

* money
* integer
* time

Input as a string literal

* literal

Input as an entityId (obtained via getCurrentPlayerAggroListTarget\_f\_s, getRandomPlayerAggroListTarget\_f\_s, getBotEid\_f\_s, getCurrentSpeakerEid\_\_s, getAggroListElement\_ff\_s)

* player
* bot
* entity

Input as a sheetId name (example: "toto.sbrick", "toto.sitem", "toto.creature")

* item
* outpost
* creature\_model
* creature
* sphrase
* sbrick

Input as a string identifier

* place
* event\_faction
* title
* bot\_name

Input as stringId (number):

*WARNING* Leveldesigner must as coder to do function that return string\_id if they want to use that type

* dyn\_string\_id
* string\_id

Input as a C++ code enum value:

Values other than these can be handled *BUT* the value *MUST* be the integer C++ code enum value. The leveldesigner should ask the coder to create a scripting function that takes a string containing an enum value (e.g., "matis") and returns the corresponding C++ enum value as an integer (e.g. 4). 

* skill
* faction
* power\_type
* race
* damage\_type
* characteristic
* score
* body\_part

## Examples

```c
($playerEid)getCurrentPlayerEid();
($botEid)group3.getBotEid(4);
()phraseBegin();
()phrasePushValue("integer", 15);
()phrasePushString("integer", "15");
()phrasePushString("literal", "Test 123");
()phrasePushString("player", $playerEid);
()phrasePushString("bot", $botEid);
()phrasePushString("item", "abc.sitem");
()phrasePushString("sbrick", "toto.sbrick");
()phrasePushString("creature_model", "toto.creature");
()phraseEndSystemMsg(0, "say", "PHRASE_WITH_SOME_PARAMETERS");
```

This example code gets the current player's entityId and a bot's entityId and then pushes various types of values as strings on the parameter stack using the `phrasePushString` function. Finally, it ends a system message with the `phraseEndSystemMsg` function.