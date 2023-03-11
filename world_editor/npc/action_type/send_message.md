---
title: Send Message
description: 
published: true
date: 2023-03-11T22:15:06.874Z
tags: 
editor: markdown
dateCreated: 2023-03-11T22:15:06.874Z
---

# send_message
The `send_message action` is used to send a message to another service. This can be useful for sending information to EGS or other external systems.

The `content` parameter is a free-form string that should be understood by the destination service.

## Parameter Syntax
```
<service name>
<content>
```

## Parameters
* <**service name**>: The name of the service to which the message will be sent.
* <**content**>: The message content as a free-form string. Can be more than one line.
  
# Example

This sends a message to the EGS service containing the mission result for the NPC group 12345 that is being handled by this state, indicating success.

```
EGS
12345
success
```