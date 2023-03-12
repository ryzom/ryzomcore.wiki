---
title: Set State Timeout
description: 
published: true
date: 2023-03-12T00:22:12.607Z
tags: 
editor: markdown
dateCreated: 2023-03-11T23:26:37.850Z
---

# set_state_timeout
The `set_state_timeout` action sets up a timer for the current state that will trigger the **state_timeout** event when the elapsed time exceeds the specified range.

This timer is canceled (disabled) when the state is changed, making it useful for limiting the duration of a state or other timed behavior that should be canceled once the state is done. When changing to a punctual state, this timer is paused instead, and resumed once the punctual state ends and if the suspended state is re-entered.

Note that the timer is reset to a disabled state whenever a state change occurs.

## Parameter Syntax

```
<min time>
[<max time>]
```

## Parameters
* <**min time**>: The minimum duration of the timer in game cycles.
* \[<**max time**>\]: *(Optional)* The maximum duration of the timer in game cycles. If specified, the actual duration of the timer will be randomly selected between min_time and max_time. Otherwise, the timer will only last for the minimum time.