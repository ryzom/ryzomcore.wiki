---
title: PD Support Service (PDSS)
description: Batch analytics service for scanning character and guild save files
published: true
date: 2026-03-14T00:00:00.000Z
tags:
editor: markdown
dateCreated: 2026-03-14T00:00:00.000Z
---

The **PD Support Service** (PDSS) is a batch analytics service that scans character and guild PDR save files from Backup Service snapshots and generates statistical reports. Despite its name suggesting a relationship with the [Persistent Data Service](/server#other-services) (PDS), PDSS reads the standard BS-based PDR character saves — the same files that `CPlayerManager` writes via `CBackupMsgSaveFile`.

The service binary is `pd_support_service` (`ryzom/server/src/pd_support_service/`). It is built on the same generic module host as GUS, but its real functionality comes from a built-in character/guild scanning system and scheduled job commands.

# What It Does

PDSS reads character save files (`account_*_?_pdr.bin`) from a BS backup directory, deserializes them into `CStatsScanCharacter` objects (a lightweight PDR-compatible mirror of the full character data), applies filters, extracts information, and writes CSV-style output files.

This was used at Nevrax to generate daily player activity reports: active player counts, inactive player analysis, per-shard breakdowns, churn metrics.

# How It Works

## Scan Scripts (`.pdss_css` files)

Scan jobs are defined in script files with three types of directives:

- **File list builders** — select which save files to scan (by glob pattern, file age, date range)
- **Filters** — select which characters pass through (by skill level, guild membership, money, activity date, shard)
- **Info extractors** — select which data to extract from matching characters (name, position, skills, play time, activity dates)

## Job Execution

Jobs are queued via the `addCharScanJob` command with an output path and one or more script files:

```
addCharScanJob ../stats/active14_aniro  filters_active.pdss_css fields_active.pdss_css filters_aniro.pdss_css
```

Multiple script files are combined — the first might define what "active" means, the second what fields to extract, and the third filters to a specific shard.

The `JobUpdatesPerUpdate` setting controls how many file reads happen per service update tick, keeping the service responsive.

## Output

Each job produces:
- A **character table** CSV with one row per matching character and columns for each info extractor
- **Frequency tables** that count occurrences of values (e.g. how many characters last logged in on each date)

# Available Filters

| Filter | Arguments | Description |
| --- | --- | --- |
| `Guild` | `<guildId> [...]` | Characters in specific guilds |
| `NoGuild` | | Characters not in any guild |
| `Money` | `<min> [<max>]` | Characters with money in range |
| `BestSkill` | `<min> [<max>]` | Characters whose best skill level is in range |
| `FileAge` | `<days>` | Only files modified within N days |
| `Since` | `<dd/mm/yyyy>` | Only files modified since a date |

# Available Info Extractors

| Extractor | Output column | Description |
| --- | --- | --- |
| `Name` | `name` | Character name |
| `Position` | position fields | Character world position |
| `Stats` | stat fields | Character stats (HP, etc.) |
| `PlayTime` | `play_hours` | Total hours played |
| `Sessions` | session count | Number of login sessions |
| `FirstActivityDate` | `start_date` | First connection date |
| `LastActivityDate` | `last_date` | Last connection date |
| `ActivityDuration` | `active_days` | Days between first and last connection |
| `RecentPlayHistory` | history fields | Recent play session history |
| `DeathPenalty` | penalty fields | Current death penalty state |
| `BestSkill` | skill fields | Highest skill level and type |

# File Description Cache (FDC)

Scanning a backup directory with tens of thousands of save files is expensive. The FDC cache (`fdcCacheAddFileSpecRecurse`) pre-scans the directory listing once and caches it in memory, so multiple scan jobs can share the file list without re-scanning the filesystem.

```
fdcCacheClear
fdcCacheAddFileSpecRecurse /home/nevrax/save_shard_backups/latest/characters/account_*_?_pdr.bin
```

# Scheduled Execution

PDSS supports `HourlyCommands` and `DailyCommands` config variables. In the Nevrax deployment, daily commands would:

1. Run external shell scripts (`hourly_script.sh`, `daily_script.sh`)
2. Rebuild the FDC cache from the latest BS backup snapshot
3. Queue scan jobs for various reports (active 7-day, active 14-day, inactive per-shard, inactive by date range)

# Guild Scanning

In addition to character scanning, PDSS can scan guild save files via `stats_guild_scan_job.cpp` and `stats_guild_commands.cpp`, extracting guild-level statistics.

# Configuration

PDSS runs standalone — no NS, no TICKS, no shard connection needed:

```
DontUseNS = 1;
DontUseTS = 1;
DontUseAES = 1;

InputFileDirectory = "/path/to/save_shard_backups/latest/characters/";
OutputFileDirectory = "../stats/";
ScriptDirectory = "../live/service_pd_support_service/scripts/";
```

# Current Status

PDSS is still built as part of the Ryzom Core server suite. The scanning code is functional and can read current PDR character saves. However, it is not part of the standard Ryzom Core 4 deployment and the `.pdss_css` script files from the Nevrax deployment are not included in the open-source release.

# See also

* [Server Reference](/server) — All shard services
* [Backup Service](/server#domain-unifier-services) — Where the save files come from
