---
title: Dynamic If
description: Evaluate an AI script condition and execute a sub-action
published: true
date: 2026-03-14T00:00:00.000Z
tags:
editor: markdown
dateCreated: 2026-03-14T00:00:00.000Z
---

# dynamic_if

> This action type is not exposed in the World Editor dropdown. It is used internally by `dynamic_if` primitive nodes, and can be used programmatically.
{.is-info}

The **dynamic_if** action evaluates an [AI script](/world_editor/ai_script) expression at runtime and executes one of its child sub-actions based on the result. Unlike [condition_if](./condition_if) which tests group variables with simple operators, `dynamic_if` can evaluate arbitrary AI script expressions.

## How it works

The last parameter is treated as an AI script expression. It is wrapped in an `if` block and compiled to bytecode at runtime. If the expression evaluates to true, the first sub-action is executed. If false and a second sub-action exists, the second sub-action is executed (else branch).

Internally, the expression is compiled as:
```
if (<expression>) { ()setConditionSuccess(1); } else { ()setConditionSuccess(0); }
```

## Parameter Syntax

```
<ai_script_expression>
```

## Parameters

- <**ai_script_expression**>: An AI script expression that evaluates to a boolean result. This can use any group variables and comparisons supported by the AI script language.

## Sub-actions

- **First child action**: Executed if the expression is true
- **Second child action** *(optional)*: Executed if the expression is false

## See also

* [Condition If](./condition_if): Tests a group variable with a simple comparison operator
* [Condition If Else](./condition_if_else): Tests a group variable and executes one of two sub-actions
* [Code](./code): Executes a full AI script code block

**Source:** `ryzom/server/src/ai_service/generic_logic_action.cpp` (line 1515)
