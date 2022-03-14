---
title: Shard Commands
description: 
published: true
date: 2022-03-14T13:45:31.814Z
tags: 
editor: markdown
dateCreated: 2020-04-16T06:28:26.363Z
---

# changeVar

Change a variable of a player: `changeVar <var> <val>`

## Variables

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

### Example

```
/a changeVar SpeedVariationModifier 150
```

## Characteristics prefixes

* Base
* Max
* Modifier
* Current

## Characteristics

* Constitution _(HP max)_
* Metabolism _(HP regen)_
* Intelligence _(Sap max)_
* Wisdom _(Sap regen)_
* Strength _(Stamina max)_
* WellBalanced _(Stamina regen)_
* Dexterity _(Focus max)_
* Will _(Focus regen)_

### Example

```
/a changeVar BaseConstitution 1000
```

## Score prefixes

* Base
* Max
* Modifier
* Current

## Scores

* HitPoints
* Stamina
* Sap
* Focus

### Example

```
/a changeVar BaseHitPoints 100000
```

## Skill prefixes

* Current
* Base
* Modifier

## Skills
### Craft
- SC
- SCA
- SCAH
- SCAHB
- SCAHBE
- SCAHBEM
- SCAHG
- SCAHGE
- SCAHGEM
- SCAHH
- SCAHHE
- SCAHHEM
- SCAHP
- SCAHPE
- SCAHPEM
- SCAHS
- SCAHSE
- SCAHSEM
- SCAHV
- SCAHVE
- SCAHVEM
- SCAL
- SCALB
- SCALBE
- SCALBEM
- SCALG
- SCALGE
- SCALGEM
- SCALP
- SCALPE
- SCALPEM
- SCALS
- SCALSE
- SCALSEM
- SCALV
- SCALVE
- SCALVEM
- SCAM
- SCAMB
- SCAMBE
- SCAMBEM
- SCAMG
- SCAMGE
- SCAMGEM
- SCAMP
- SCAMPE
- SCAMPEM
- SCAMS
- SCAMSE
- SCAMSEM
- SCAMV
- SCAMVE
- SCAMVEM
- SCAS
- SCASB
- SCASBE
- SCASBEM
- SCASS
- SCASSE
- SCASSEM
- SCJ
- SCJA
- SCJAA
- SCJAAE
- SCJAAEM
- SCJB
- SCJBA
- SCJBAE
- SCJBAEM
- SCJD
- SCJDA
- SCJDAE
- SCJDAEM
- SCJE
- SCJEA
- SCJEAE
- SCJEAEM
- SCJP
- SCJPA
- SCJPAE
- SCJPAEM
- SCJR
- SCJRA
- SCJRAE
- SCJRAEM
- SCM
- SCM1
- SCM1A
- SCM1AE
- SCM1AEM
- SCM1D
- SCM1DE
- SCM1DEM
- SCM1M
- SCM1ME
- SCM1MEM
- SCM1P
- SCM1PE
- SCM1PEM
- SCM1S
- SCM1SE
- SCM1SEM
- SCM1T
- SCM1TE
- SCM1TEM
- SCM2
- SCM2A
- SCM2AE
- SCM2AEM
- SCM2M
- SCM2ME
- SCM2MEM
- SCM2P
- SCM2PE
- SCM2PEM
- SCM2S
- SCM2SE
- SCM2SEM
- SCMC
- SCMCA
- SCMCAE
- SCMCAEM
- SCR
- SCR1
- SCR1P
- SCR1PE
- SCR1PEM
- SCR2
- SCR2A
- SCR2AE
- SCR2AEM
- SCR2L
- SCR2LE
- SCR2LEM
- SCR2R
- SCR2RE
- SCR2REM

### Fight

- SF
- SFM
- SFM1
- SFM1B
- SFM1BM
- SFM1BMM
- SFM1BS
- SFM1BSM
- SFM1P
- SFM1PS
- SFM1PSM
- SFM1S
- SFM1SA
- SFM1SAM
- SFM1SS
- SFM1SSM
- SFM2
- SFM2B
- SFM2BM
- SFM2BMM
- SFM2P
- SFM2PP
- SFM2PPM
- SFM2S
- SFM2SA
- SFM2SAM
- SFM2SS
- SFM2SSM
- SFMC
- SFMCA
- SFMCAD
- SFMCADM
- SFMCAH
- SFMCAHM
- SFR
- SFR1
- SFR1A
- SFR1AP
- SFR1APM
- SFR2
- SFR2A
- SFR2AA
- SFR2AAM
- SFR2AL
- SFR2ALM
- SFR2AR
- SFR2ARM

### Harvest

@startuml
!pragma layout smetana
label SH
label SHF
label SHFD
label SHFDA
label SHFDAE
label SHFDAEM
label SHFF
label SHFFA
label SHFFAE
label SHFFAEM
label SHFJ
label SHFJA
label SHFJAE
label SHFJAEM
label SHFL
label SHFLA
label SHFLAE
label SHFLAEM
label SHFP
label SHFPA
label SHFPAE
label SHFPAEM
SH -d-> SHF
SHF -d-> SHFD
SHFD -d-> SHFDA
SHFDA -d-> SHFDAE
SHFDAE -d-> SHFDAEM
SHF -d-> SHFF
SHFF -d-> SHFFA
SHFFA -d-> SHFFAE
SHFFAE -d-> SHFFAEM
SHF -d-> SHFJ
SHFJ -d-> SHFJA
SHFJA -d-> SHFJAE
SHFJAE -d-> SHFJAEM
SHF -d-> SHFL
SHFL -d-> SHFLA
SHFLA -d-> SHFLAE
SHFLAE -d-> SHFLAEM
SHF -d-> SHFP
SHFP -d-> SHFPA
SHFPA -d-> SHFPAE
SHFPAE -d-> SHFPAEM
@enduml

### Magic

- SM
- SMD
- SMDA
- SMDAA
- SMDAAE
- SMDAAEM
- SMDH
- SMDHA
- SMDHAE
- SMDHAEM
- SMO
- SMOA
- SMOAA
- SMOAAE
- SMOAAEM
- SMOE
- SMOEA
- SMOEAE
- SMOEAEM

## Commands

- /a setFamePlayer <Faction> <desiredFame>
  
### Example 

- Target yourself: /a setFamePlayer Karavan 50
  

