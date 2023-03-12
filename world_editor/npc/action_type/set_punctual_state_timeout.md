---
title: Set Punctual State Timeout
description: 
published: true
date: 2023-03-12T00:24:51.581Z
tags: 
editor: markdown
dateCreated: 2023-03-12T00:23:25.378Z
---

# set_punctual_state_timeout
The **set_punctual_state_timeout** action sets up a timer for the current state that will trigger the **punctual_state_timeout** event when the elapsed time exceeds the specified range. It is similar to **set_state_timeout**, but specific to punctual states.

This timer is canceled (disabled) when the punctual state is ended or changed, making it useful for limiting the duration of a state or other timed behavior that should be canceled once the state is done.

## Parameter Syntax

```
<min time>
[<max time>]
```

## Parameters
* <**min time**>: The minimum duration of the timer in game cycles.
* \[<**max time**>\]: *(Optional)* The maximum duration of the timer in game cycles. If specified, the actual duration of the timer will be randomly selected between min_time and max_time. Otherwise, the timer will only last for the minimum time.