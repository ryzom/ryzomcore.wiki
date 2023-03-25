---
title: Player Variables
description: 
published: true
date: 2023-03-25T02:12:46.917Z
tags: 
editor: markdown
dateCreated: 2023-03-25T02:11:00.981Z
---

> TODO: Make nice tables with descriptions
{.is-danger}

Player variables can be changed using the `changeVar` [shard command](./shard_commands).

| Command | Target | Arguments | Privileges | Description |
| --- | --- | --- | --- | --- |
| changeVar | player | `<var> <val>` | :DEV:SGM:GM: | Change a [variable of a player](./player_variables) |

# Variables

* SpeedVariationModifier
* MeleeAttackModifierOnSelf
* MeleeAttackModifierOnEnemy
* RangeAttackModifierOnSelf
* AttackModifierOnSelf
* RangeAttackModifierOnEnemy
* MagicCastingModifierOnSelf
* MagicCastingModifierOnEnemy
* ChanceToFailStrategy
* ChanceToFailSpell
* ChanceToFailFaber
* ChanceToFailHarvest
* ChanceToFailTracking
* MeleeAttackSlow
* MeleeSlashingDamageArmor
* MeleeBluntDamageArmor
* MeleePiercingDamageArmor
* MeleeDamageModifierFactor
* RangeDamageModifierFactor
* CreatureMeleeTakenDamageFactor
* CreatureRangeTakenDamageFactor
* CombatBrickLatencyMultiplier
* MagicBrickLatencyMultiplier
* ArmorQualityModifier
* WeaponQualityModifier
* ArmorAbsorbtionMultiplier

## Example

```
/a changeVar SpeedVariationModifier 150
```

# Characteristics prefixes

* Base
* Max
* Modifier
* Current

# Characteristics

* Constitution _(HP max)_
* Metabolism _(HP regen)_
* Intelligence _(Sap max)_
* Wisdom _(Sap regen)_
* Strength _(Stamina max)_
* WellBalanced _(Stamina regen)_
* Dexterity _(Focus max)_
* Will _(Focus regen)_

## Example

```
/a changeVar BaseConstitution 1000
```

# Score prefixes

* Base
* Max
* Modifier
* Current

# Scores

* HitPoints
* Stamina
* Sap
* Focus

## Example

```
/a changeVar BaseHitPoints 100000
```

# Skill prefixes

* Current
* Base
* Modifier