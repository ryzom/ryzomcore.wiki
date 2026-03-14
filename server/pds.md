---
title: Persistent Data Service (PDS)
description: Typed column-store database service for structured game data persistence
published: true
date: 2026-03-14T00:00:00.000Z
tags:
editor: markdown
dateCreated: 2026-03-14T00:00:00.000Z
---

The **Persistent Data Service** (PDS) was a typed column-store database and ORM system designed to be the structured persistence layer for Ryzom. It tracked individual column-level changes with timestamps, enabling audit trails and GM investigation queries. PDS was running in the original Nevrax production deployment but was broken as collateral damage during the Shard Unifier transition. Only part of the game data was ever migrated to it.

# What PDS Was Meant to Be

PDS was designed as a replacement for manual PDR serialization, not just an add-on logging layer. The `.pds` schema language is a full ORM: typed columns, primary keys, parent/child foreign key relationships, `onChange` callbacks, `onInit` blocks, class inheritance, and automatic container management. The `pd_parser` tool (`ryzom/tools/pd_parser/`) generates complete C++ classes from these schemas.

However, the migration was never completed. Only **guilds, fame, and missions** got `.pds` schemas. Characters, items, inventories, skills, friends lists, pets, respawn points, and everything else player-related remained on the manual PDR path — the large `PERSISTENT_DATA` macro blocks in `persistent_player_data.cpp`. A commented-out `pd_logs.pds` in `egs_pd.pds` suggests structured logging was also planned but never implemented.

The proxy classes (`CFameContainerProxy`, etc.) that bridge PD objects back into PDR serialization are the clearest sign of the interrupted migration. If PDS was the sole persistence path, there would be no need to re-serialize PD objects into PDR. The proxies exist because the PDR/BS save path was kept as the working mechanism while PDS was being rolled out.

# How It Works

## Schema Definition

Schemas are defined in `.pds` files under `entities_game_service/pd_scripts/`. Example from `guild.pds`:

```
file "entities_game_service/guild_pd"
{
    derived class CGuildPD key(Id)
    {
        TGuildId        Id;
        uint64          Money;
        uint32          CreationDate;
        TPeople         Race;
        uint64          Icon;
        uint32          Building;
        uint32          Version;

        CGuildMemberPD:Guild<>  Members
        {
            onChange()
            @[
                IGuildManager::getInstance().guildMemberListChanged(this);
            ]@
        }
    }
}
```

The `pd_parser` code generator produces `*_pd.h` and `*_pd.cpp` files from these schemas. Each generated class has typed setters that automatically queue column updates to `CPDSLib`.

## Generated Classes

| Schema | Generated classes | Purpose |
| --- | --- | --- |
| `fame.pds` | `CFameContainerPD`, `CFameContainerEntryPD`, `CGuildFameContainerPD` | Fame values |
| `guild.pds` | `CGuildPD`, `CGuildMemberPD`, `CGuildContainerPD` | Guild data, membership, container |
| `mission.pds` | `CMissionPD`, `CMissionSoloPD`, `CMissionTeamPD`, `CMissionGuildPD`, `CMissionContainerPD`, step/compass/teleport/place/AI group classes | Active mission state |
| `egs_pd.pds` | `EGSPD` namespace init/update | Top-level registration (19 classes total) |

These classes are still used in the current EGS as in-memory data structures. The generated code compiles and runs — the class mappings in `egs_pd.cpp` match the `.pds` schemas exactly.

## Data Flow

When PDS was active, every setter call (e.g. `CGuildPD::setMoney()`) queued a column update in `CPDSLib`. These updates were written as timestamped delta logs, which [LAS](#las-queries) could query for GM investigation.

In the current codebase, the delta log writing is broken (see [What Happened](#what-happened)), so the update queue is silently cleared every 5 seconds. Actual persistence of the PD classes goes through PDR:

- **Fame and missions** are serialized into the character's PDR file via proxy classes in `persistent_player_data.cpp` (e.g. `CFameContainerProxy` wraps `CFameContainerPD`)
- **Guilds** are saved separately by `CGuildManager` as individual files through BS

Each character save overwrites the previous file — there is no change history.

# Storage Model

PDS uses a **reference + delta** storage model with no SQL database — all data is flat binary files on the filesystem (via BS).

## In Memory

`CTableBuffer` holds the live data as a hash map of row index → flat byte array (`CHashMap<TRowIndex, uint8*>`). Each row is a fixed-size byte buffer with a header (allocation/dirty flags, dirty timestamp, optional mapped key for keyed tables) followed by the column data packed at fixed offsets. This is a classic column-store laid out in row-major order.

## Reference Files (`.dbref`)

One file per table chunk, containing the full state of every row as flat binary. These are point-in-time snapshots. RBS (Reference Builder Service) builds new references by applying all accumulated deltas to the previous reference. The file format includes a header with base/end row indices, timestamp, and delta ID range.

## Delta Files (`.pd_log`)

Timestamped log files containing `CUpdateLog` entries — individual column changes with start/end timestamps. Each entry records which table, row, and column changed and what the new value is. These are the files that LAS queries for audit investigation. Written periodically (every `PDLogUpdate` seconds, default 5) by `pd_lib` — when it was working.

## Schema Description (`description.xml`)

The XML database description, generated from the `.pds` schemas and stored alongside the reference/delta files. Contains type definitions, table structures, column names and types. LAS loads this to decode binary column data into human-readable output.

## Delta Compaction (RBS)

Raw deltas accumulate quickly, so a three-tier compaction system keeps the storage manageable:

1. `pd_lib` writes raw deltas every few seconds
2. **RBS** (`pd_reference_builder/`) compacts fine-grained deltas into coarser ones (seconds → minutes → hours)
3. **RBS** builds new references by applying accumulated hour/minute deltas to the previous reference, then prunes old deltas

PDS sends two message types to RBS:

- **`RB_GEN_DELTA`** — Merge fine-grained deltas into a coarser delta file (e.g. all second-level deltas for a minute period into one minute-level file). After merging, the finer-grained source files are deleted.
- **`RB_GEN_REF`** — Build a new reference snapshot. Loads the previous `.dbref` files, applies all deltas in the specified timestamp range, writes new `.dbref` files. After success, deltas older than a configurable threshold are pruned.

Tasks run in background threads, queued and executed one at a time. If the requesting PDS goes down, pending tasks are cancelled. RBS reports success or failure back to PDS via `RB_TASK_SUCCESS` / `RB_TASK_FAILED`.

## File Layout

```
save_shard/<shard>/pds/
├── description.xml          # Schema for decoding
├── ref/
│   ├── 0000_0000.dbref      # Reference snapshot for table 0, chunk 0
│   ├── 0001_0000.dbref      # Reference snapshot for table 1, chunk 0
│   └── ...
├── seconds/                 # Raw deltas (written by pd_lib, compacted by RBS)
│   └── ...
├── minutes/                 # Compacted minute-level deltas
│   └── ...
└── hours/                   # Compacted hour-level deltas
    ├── 2007.05.04.14.00_0000.pd_log
    └── ...
```

# Architecture

## Client Library (`pd_lib/`)

`CPDSLib` is linked into EGS and IOS. It was designed with two modes:

- **PDS mode** (`_UsePDS = true`) — Sends `PD_UPDATE` messages to the PDS server over the network
- **Local mode** (`_UsePDS = false`) — Writes delta logs locally via `_PDBsi`, a dedicated backup interface to a separate PD Backup Service pair

Key methods: `init(xmlDescription)`, `set(table, row, column, value)`, `allocateRow()` / `deallocateRow()`, `update()` (called each tick).

## PDS Server (`persistant_data_service/`)

A complete, fully implemented service. Receives `PD_INIT` (schema registration), `PD_UPDATE` (row-level changes), and `PD_SHEETID_MAPPING` messages. Stores data in typed column buffers, writes timestamped delta files, and coordinates with RBS (Reference Builder Service) for optimized snapshots.

## LAS — Log Analyser Service

LAS was the consumer of PDS delta logs. It opens a web TCP socket for queries from the admin interface, runs them in background threads, and returns paginated, filterable results.

| Command | Description |
| --- | --- |
| `displayLogs [shard:]<dbId> <startdate> [enddate]` | Show all changes in a time range |
| `searchEId [shard:]<dbId> <entityId> <startdate> [enddate]` | Find all changes involving a specific entity |
| `searchEIds [shard:]<dbId> <eid> [eid...] - <startdate> [enddate]` | Search for multiple entities |
| `searchString [shard:]<dbId> <string> <startdate> [enddate]` | Search for a string in change logs |
| `searchValueByEId [shard:]<dbId> <entityId> <valuePath> <startdate> [enddate]` | Track a specific value for an entity over time |
| `displayDescription [shard:]<dbId>` | Show the database schema |
| `displayTableDescription [shard:]<dbId> <tableName>` | Show a specific table's columns |

Date format: `YYYY.MM.DD.hh.mm[.ss]` or relative like `-24h`, `-7d`, `+1h`.

In the Nevrax deployment, LAS ran as master/slave pairs on the PD backup machines, with per-shard `PDRootDirectory` paths.

# What Happened

1. **Nevrax production**: PDS delta logging was active. `pd_lib` wrote delta logs through `_PDBsi`, a dedicated `CBackupServiceInterface` connected to a separate PD Backup Service pair (`PDBSHost`/`SlavePDBSHost` on dedicated machines). LAS queried these logs for GM investigation.

2. **Shard Unifier transition**: The backup service interface was refactored. `_PDBsi`, its `"PDBS"` service connection, and the `PDBSHost`/`SlavePDBSHost` config variables were all removed from `_backup_service_interface_singleton.cpp`. This broke compilation of all `pd_lib.cpp` code that referenced `PDBsi`.

3. **Quick fix**: Rather than rewiring the logging to the main BS, all file-writing code in `pd_lib.cpp` (lines 620-703) was commented out. The update queue is now silently cleared every 5 seconds with no persistence.

4. **No visible breakage**: Character and guild persistence continued working through the PDR/BS save path. The loss of PDS delta logging and LAS query capability went unnoticed because the audit trail was a secondary feature, not the primary save mechanism.

# Why It Matters

PDS provided capabilities that are lost without it:

- **Change history**: Every column update is logged with a timestamp. GMs can answer "when exactly did this guild lose money?" or "what changed on this player's missions in the last hour?" Without PDS, each save overwrites the previous file — there is no change history unless external scripts archive snapshots.
- **LAS investigation**: Structured queries across delta logs by entity ID, time range, column path, or string search. Currently non-functional.
- **Incremental I/O**: Only changed columns are written each tick, rather than re-serializing entire character blobs periodically.

# Restoring PDS

**Minimal fix** (restore delta logging for LAS): Rewire the commented-out logging code in `pd_lib.cpp` (lines 620-703) to use `BsiGlobal` or the shard-dependent `Bsi` instead of the removed `_PDBsi`. Since BS is now domain-wide with per-shard subdirectories via `SaveFilesDirectory`, a dedicated PD backup pair is no longer needed.

**Full restoration** (PDS server mode): Would additionally require calling `usePDS()` from EGS/IOS init (gated by a config variable) and configuring a PDS service instance at the domain level.

**Completing the migration**: Moving characters, items, and inventories to `.pds` schemas would make PDS the comprehensive persistence and audit system it was designed to be. The `pd_parser` tool and schema language are ready — the work is in writing the `.pds` schemas and removing the manual `PERSISTENT_DATA` macro blocks.

# See also

* [Server Reference](/server) — All shard services
* [PDSS — PD Support Service](/server/pdss) — Batch analytics that scans PDR character saves
* [Backup Service](/server#domain-unifier-services) — The BS-based persistence path
