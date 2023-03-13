---
title: Punctual State End
description: 
published: true
date: 2023-03-12T01:51:33.825Z
tags: 
editor: markdown
dateCreated: 2023-03-11T17:57:13.299Z
---

# punctual_state_end

The **punctual_state_end** action eactivates the current punctual state and returns to the previously suspended positional state.

*This action has no parameters.*

# See also

* [Punctual State](./punctual_state): An action that suspends the current active state and begins a punctual state, which has no positional behavior.
* [Begin State](./begin_state): An action that switches to another state.
* [Random Select State](./random_select_state): An action that changes the state of the NPC group to one of the listed states at random based on their assigned weights.
* [Set Punctual State Timeout](./set_punctual_state_timeout): A timer that triggers the `punctual_state_timeout` event unless the punctual state is ended or changed before the timer elapses.