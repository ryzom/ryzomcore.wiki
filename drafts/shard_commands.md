---
title: Shard Commands
description: 
published: true
date: 2023-03-24T00:54:18.703Z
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

@startuml
!pragma layout smetana

label SF
label SFM
label SFM1
label SFM1B
label SFM1BM
label SFM1BMM
label SFM1BS
label SFM1BSM
label SFM1P
label SFM1PS
label SFM1PSM
label SFM1S
label SFM1SA
label SFM1SAM
label SFM1SS
label SFM1SSM
label SFM2
label SFM2B
label SFM2BM
label SFM2BMM
label SFM2P
label SFM2PP
label SFM2PPM
label SFM2S
label SFM2SA
label SFM2SAM
label SFM2SS
label SFM2SSM
label SFMC
label SFMCA
label SFMCAD
label SFMCADM
label SFMCAH
label SFMCAHM
label SFR
label SFR1
label SFR1A
label SFR1AP
label SFR1APM
label SFR2
label SFR2A
label SFR2AA
label SFR2AAM
label SFR2AL
label SFR2ALM
label SFR2AR
label SFR2ARM
SF -d-> SFM
SFM -d-> SFM1
SFM1 -d-> SFM1B
SFM1B -d-> SFM1BM
SFM1BM -d-> SFM1BMM
SFM1B -d-> SFM1BS
SFM1BS -d-> SFM1BSM
SFM1 -d-> SFM1P
SFM1P -d-> SFM1PS
SFM1PS -d-> SFM1PSM
SFM1 -d-> SFM1S
SFM1S -d-> SFM1SA
SFM1SA -d-> SFM1SAM
SFM1S -d-> SFM1SS
SFM1SS -d-> SFM1SSM
SFM -d-> SFM2
SFM2 -d-> SFM2B
SFM2B -d-> SFM2BM
SFM2BM -d-> SFM2BMM
SFM2 -d-> SFM2P
SFM2P -d-> SFM2PP
SFM2PP -d-> SFM2PPM
SFM2 -d-> SFM2S
SFM2S -d-> SFM2SA
SFM2SA -d-> SFM2SAM
SFM2S -d-> SFM2SS
SFM2SS -d-> SFM2SSM
SFM -d-> SFMC
SFMC -d-> SFMCA
SFMCA -d-> SFMCAD
SFMCAD -d-> SFMCADM
SFMCA -d-> SFMCAH
SFMCAH -d-> SFMCAHM
SF -d-> SFR
SFR -d-> SFR1
SFR1 -d-> SFR1A
SFR1A -d-> SFR1AP
SFR1AP -d-> SFR1APM
SFR -d-> SFR2
SFR2 -d-> SFR2A
SFR2A -d-> SFR2AA
SFR2AA -d-> SFR2AAM
SFR2A -d-> SFR2AL
SFR2AL -d-> SFR2ALM
SFR2A -d-> SFR2AR
SFR2AR -d-> SFR2ARM
@enduml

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
  

