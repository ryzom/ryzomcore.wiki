---
title: Condition If
description: 
published: true
date: 2023-03-11T15:33:58.621Z
tags: 
editor: markdown
dateCreated: 2023-03-11T14:06:35.351Z
---

# condition\_if

This action performs a conditional test on group variables. It requires one sub-action. If the condition is met, then the sub-action is executed.

## Parameters

* **condition expression**: The condition expression to evaluate.

## Condition Expression

The condition expression must follow the pattern:
 
`<local_variable> <operator> <local_variable|foreign_variable|constant_value>`

where `operator` can be one of `<`, `>`, `=`, `!=`, `<=`, `>=`.

Each group has a set of four variables with IDs 0 to 3\. Local variables are the variables of the current group and are expressed with a `v` followed by the variable ID (0-3), for example, `v0`.

Foreign variables are variables that come from another group. They are expressed with the group name followed by a colon `:` and then followed by a local variable identifier (`v`), for example, `group_1:v2`. Note that foreign variables are accessible only if the group name is unique in the manager or the world.

Constant values are floating-point numerical expressions in base 10\.

# See also

* [Condition If Else](./condition_if_else) (**condition_if_else**): Similar to condition_if, but includes a sub-action to execute if the condition is not matched.
* [Multi Actions](./multi_actions) (**multi_actions**): Allows for multiple actions to be executed in sequence.
* random_select: Selects a random sub-action to execute from a list of possible actions.
* set_variable: Allows for modification of local variables or variables from another group.