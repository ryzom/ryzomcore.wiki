---
title: Persistent Data Service (PDS)
description: Typed column-store database service for structured game data persistence
published: true
date: 2026-03-14T00:00:00.000Z
tags:
editor: markdown
dateCreated: 2026-03-14T00:00:00.000Z
---

The **Persistent Data Service** (PDS) is a typed column-store database service designed for structured persistence of game data like guilds, missions, and fame. It was part of the original Nevrax production infrastructure but was broken during the Shard Unifier transition and is currently non-functional.

# Architecture

PDS has three components:

- **`pd_lib/`** — Client library (`CPDSLib`) linked into EGS and IOS. Buffers column updates and sends them to the PDS service (or writes locally).
- **`persistant_data_service/`** — The PDS server. Receives updates, stores them in typed tables, writes timestamped delta logs, coordinates with RBS for snapshots.
- **Code-generated `*_pd.h` classes** — C++ classes generated from `.pds` schema files. Each class maps to a PDS table with typed columns and change-tracking setters.

## Data Flow (when active)

```
EGS code → CGuildPD::setMoney() → CPDSLib::set() → message queue
    → PD_UPDATE message → PDS service → delta log files → RBS snapshots
                                                        → LAS queries
```

## Data Flow (current, PDS disabled)

```
EGS code → CGuildPD::setMoney() → CPDSLib::set() → message queue
    → queue silently cleared every 5 seconds (no delta log written)

All persistence goes through the PDR/BS path:
EGS → CPlayerManager::savePlayerCharRecurs() → PDR serialize → CBackupMsgSaveFile → BS
```

The PD classes (fame, missions) are saved **through** PDR via proxy classes in `persistent_player_data.cpp` — e.g. `CFameContainerProxy` wraps `CFameContainerPD` and serializes it into the character's PDR file. Guilds are saved separately by `CGuildManager` as individual guild files through BS.

PDS was never the primary save mechanism — it was an **additional** change-tracking layer on top. All data was always recoverable from the PDR saves; PDS added the history of individual column changes between saves.

# Schema Definition (`.pds` files)

PDS schemas are defined in `.pds` files under `entities_game_service/pd_scripts/`. A code generator produces the `*_pd.h` and `*_pd.cpp` files from these schemas.

Example from `guild.pds`:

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

This generates a `CGuildPD` class with typed setters that automatically queue column updates to `CPDSLib`. The `onChange` callback fires when the column is modified. The `key(Id)` declares the primary key. `parent`/child relationships define foreign key references between tables.

## Generated Classes

| Schema | Generated classes | Purpose |
| --- | --- | --- |
| `guild.pds` | `CGuildPD`, `CGuildMemberPD` | Guild data and membership |
| `guild.pds` | `CGuildContainerPD` | Guild container |
| `mission.pds` | `CMissionPD`, `CMissionSoloPD`, `CMissionTeamPD`, `CMissionGuildPD`, `CMissionContainerPD`, step/compass/teleport classes | Mission state |
| `fame.pds` | `CFameContainerPD`, `CFameContainerEntryPD`, `CGuildFameContainerPD` | Fame values |
| `egs_pd.pds` | `EGSPD` namespace init/update | Top-level PDS registration |

These classes are still used in the current EGS codebase as in-memory data structures. Their PDS persistence path is broken, but the separate BS-based PDR save path handles actual persistence.

# PDS Service Implementation

The PDS server (`persistant_data_service/`) is a complete implementation:

| File | Purpose |
| --- | --- |
| `db_manager.cpp` | Manages databases, builds deltas, sends acknowledgments |
| `db_manager_messages.cpp` | Handlers for `PD_INIT`, `PD_UPDATE`, `PD_SHEETID_MAPPING` |
| `pds_database.cpp` | Database initialization, table management |
| `pds_table.cpp` | Table buffer management, column storage |
| `pds_type.cpp` / `pds_column.cpp` / `pds_attribute.cpp` | Type system |

The server stores data in typed column buffers, writes timestamped delta files, and coordinates with [RBS](/server#not-used-in-production) (Reference Builder Service) for building optimized snapshots.

# Client Library (`CPDSLib`)

`CPDSLib` in `pd_lib/` is the interface between game services and PDS.

Key methods:
- `init(xmlDescription)` — Registers callbacks for `"PDS"` service, sends XML schema on connect
- `usePDS()` — Enables network mode (sends updates to PDS service). **Never called in current code.**
- `set(table, row, column, value)` — Queues a column update
- `allocateRow()` / `deallocateRow()` — Row lifecycle
- `update()` — Called each tick. Flushes queued updates (to PDS if connected, or to local delta logs)
- `PDSReady()` — Returns true when ready to accept updates. When `_UsePDS` is false, always returns true.

## Dual Mode

`CPDSLib` was designed to operate in two modes:

- **PDS mode** (`_UsePDS = true`) — Sends `PD_UPDATE` messages to the PDS service over the network
- **Local mode** (`_UsePDS = false`) — Writes delta logs locally via `_PDBsi` (a dedicated backup interface to a separate PD Backup Service pair)

Both modes are currently broken:
- `usePDS()` is never called, so PDS mode is never activated
- `_PDBsi` was removed during the Shard Unifier refactoring, so the local file-writing code was commented out

# Incomplete Migration

PDS appears to have been an intended replacement for the manual PDR serialization system, with the migration abandoned partway through.

The PDS schema language (`.pds`) is significantly more expressive than the PDR `PERSISTENT_DATA` macros — it supports typed columns, primary keys, parent/child foreign key relationships, `onChange` callbacks, `onInit` blocks, class inheritance (`derived class`), and automatic container management. The `pd_parser` code generator produces complete C++ classes from these schemas. This is a full ORM, not a logging add-on.

However, only **guilds, fame, and missions** were migrated to `.pds` schemas. Characters, items, inventories, skills, friends lists, pets, respawn points, and everything else player-related remained on the manual PDR path — the large `PERSISTENT_DATA` macro blocks in `persistent_player_data.cpp`.

The proxy classes (`CFameContainerProxy`, etc.) that bridge PD objects back into PDR serialization are the clearest sign of an interrupted migration. If PDS was the intended sole persistence path, there would be no need to serialize PD objects into PDR — PDS would handle their persistence directly. The proxies exist because the PDR/BS save path was kept as the real persistence mechanism while PDS was still being rolled out.

The likely intended plan was:
1. Build PDS as the new structured persistence system
2. Migrate data types to `.pds` schemas, starting with the most relational ones (guilds, fame, missions)
3. Eventually move characters, items, inventories, and skills to `.pds`
4. PDS becomes the sole persistence path, eliminating manual PDR serialization

The migration stalled after step 2. The `pd_logs.pds` schema (commented out in `egs_pd.pds`) suggests structured logging through PDS was also planned but never completed.

# What Happened

1. **Nevrax production**: PDS was active. `_PDBsi` connected to a dedicated PD Backup Service pair (`PDBSHost`/`SlavePDBSHost` on separate machines). Delta logs were written through this BS pair. [LAS](/server/pdss) queried these delta logs for GM investigation.

2. **Shard Unifier transition**: The backup service interface was refactored (`_backup_service_interface_singleton.cpp`). The `_PDBsi` member, its `"PDBS"` service connection, and the `PDBSHost`/`SlavePDBSHost` config variables were all removed. This broke compilation of all `pd_lib.cpp` code that referenced `PDBsi`.

3. **Quick fix**: Rather than rewiring the logging to the main BS, all file-writing code in `pd_lib.cpp` (lines 620-703) was commented out. The message queue is now silently cleared every 5 seconds.

4. **No visible breakage**: Character and guild persistence continued working through the completely independent BS-based PDR save path (`CPlayerManager::savePlayerCharRecurs()` → `BsiGlobal`). The PDS delta logging and LAS queries silently stopped working.

# Why PDS Matters

The current BS/PDR persistence path works for saving and loading game state, but PDS provided capabilities that are lost without it:

## Change History (Audit Trail)

PDS tracks **individual column changes with timestamps**. Every time `CGuildPD::setMoney()` is called, that single update is logged with the tick it happened. This gives GMs the ability to answer questions like "when exactly did this guild lose 500,000 dappers?" or "what happened to this player's items between 3pm and 4pm?" With the current BS/PDR system, each save overwrites the previous file — there is no change history. External scripts (like PDSS's `daily_script.sh`) can archive snapshots to `IncrementalBackupDirectory`, but investigating a player complaint would require diffing two full binary blobs — if a matching snapshot even exists.

## LAS Queries

The [Log Analyser Service](/server#other-services) (LAS) was the consumer of PDS delta logs. It opens a web TCP socket and accepts queries from a web administration interface. Queries run in background threads and return paginated, filterable results. Available query commands:

| Command | Description |
| --- | --- |
| `displayLogs [shard:]<dbId> <startdate> [enddate]` | Show all changes in a time range |
| `searchEId [shard:]<dbId> <entityId> <startdate> [enddate]` | Find all changes involving a specific entity |
| `searchEIds [shard:]<dbId> <eid> [eid...] - <startdate> [enddate]` | Search for multiple entities |
| `searchString [shard:]<dbId> <string> <startdate> [enddate]` | Search for a string in change logs |
| `searchValueByEId [shard:]<dbId> <entityId> <valuePath> <startdate> [enddate]` | Track a specific column value for an entity over time |
| `displayDescription [shard:]<dbId>` | Show the database schema |
| `displayTableDescription [shard:]<dbId> <tableName>` | Show a specific table's columns |

Date format: `YYYY.MM.DD.hh.mm[.ss]` or relative like `-24h`, `-7d`, `+1h`.

LAS loads the XML database description (generated alongside the delta logs) to decode column types and display human-readable output. Each shard has its own PDS log directory (configured via `PDRootDirectory`), so queries are per-shard. In the Nevrax deployment, LAS ran as master/slave pairs on the PD backup machines.

## Incremental I/O

With PDS, only changed columns are persisted each tick — not full character blobs. For a shard with thousands of simultaneous players, this is significantly less I/O than periodically re-serializing entire character states.

## Structured Access for Analytics

[PDSS](/server/pdss) currently scans full PDR character blobs for batch analytics, requiring deserialization of the entire character to extract any field. PDS column storage would enable more efficient targeted queries.

# Restoring PDS

To restore the delta log writing (for LAS queries), the minimal fix would be to rewire the local logging path in `pd_lib.cpp` (lines 620-703) to use `BsiGlobal` or the shard-dependent `Bsi` instead of the removed `_PDBsi`. Since BS is now domain-wide with per-shard subdirectories via `SaveFilesDirectory`, a dedicated PD backup pair is no longer needed — the logs would go through the same BS as everything else.

Full restoration of the PDS server mode would additionally require:
- Calling `usePDS()` from EGS/IOS init (possibly gated by a config variable)
- Configuring a PDS service instance — this would need to be domain-level since BS storage is now unifier-wide, unlike the original per-shard PDS design

# See also

* [Server Reference](/server) — All shard services
* [PDSS — PD Support Service](/server/pdss) — Batch analytics that reads PDS/PDR data
* [Backup Service](/server#domain-unifier-services) — The BS-based persistence that replaced PDS in practice
