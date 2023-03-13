---
title: NPC Say
description: 
published: true
date: 2023-03-12T01:52:20.075Z
tags: 
editor: markdown
dateCreated: 2023-03-11T21:32:44.674Z
---

# npc_say
The **npc_say** action is similar to the [Say](./say) (**say**) action, but allows specifying which NPC is talking and using literal sentences.

## Parameter Syntax
```
<npc_name>
<sentence|dss_id>
```

## Parameters
* <**npc_name**>: The name of the NPC to speak.
* <**sentence**|**dss_id**>: The literal sentence or DSS ID to speak. This value can be either a literal string or a DSS ID (in the format "DSS_\<id>\").

There are no options for phrase translation or message mode, the action always uses the "say" mode.

# See also

* [Say](./say): An action that allows a bot to say something in chat. Unlike `npc_say`, this action can be used with only the first bot in a group.
* [Emot](./emot): An action that allows a bot to play an emote. This can be used in combination with `npc_say` to make the bot express emotions in chat.
* [Code](./code): An action that executes a block of AI script code. This can be used to create more advanced chat messages that involve variables or other calculations.