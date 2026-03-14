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
    → queue silently cleared every 5 seconds (no persistence through this path)

Character/guild persistence goes through separate BS path:
EGS → CPlayerManager::savePlayerCharRecurs() → CBackupMsgSaveFile → BS
```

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

# What Happened

1. **Nevrax production**: PDS was active. `_PDBsi` connected to a dedicated PD Backup Service pair (`PDBSHost`/`SlavePDBSHost` on separate machines). Delta logs were written through this BS pair. [LAS](/server/pdss) queried these delta logs for GM investigation.

2. **Shard Unifier transition**: The backup service interface was refactored (`_backup_service_interface_singleton.cpp`). The `_PDBsi` member, its `"PDBS"` service connection, and the `PDBSHost`/`SlavePDBSHost` config variables were all removed. This broke compilation of all `pd_lib.cpp` code that referenced `PDBsi`.

3. **Quick fix**: Rather than rewiring the logging to the main BS, all file-writing code in `pd_lib.cpp` (lines 620-703) was commented out. The message queue is now silently cleared every 5 seconds.

4. **No visible breakage**: Character and guild persistence continued working through the completely independent BS-based PDR save path (`CPlayerManager::savePlayerCharRecurs()` → `BsiGlobal`). The PDS delta logging and LAS queries silently stopped working.

# Restoring PDS

To restore PDS functionality, the minimal fix would be to rewire the local logging path to use `BsiGlobal` (or `Bsi`) instead of the removed `_PDBsi`. This would restore the delta log files that LAS depends on, without needing to run the PDS server. The commented-out code in `pd_lib.cpp` lines 620-703 shows exactly what needs to be reconnected.

Full restoration of the PDS server mode would additionally require:
- Calling `usePDS()` from EGS/IOS init (possibly gated by a config variable)
- Configuring a PDS service instance in the shard
- Optionally restoring the dedicated PD Backup Service pair

# See also

* [Server Reference](/server) — All shard services
* [PDSS — PD Support Service](pdss) — Batch analytics that reads PDS/PDR data
* [Backup Service](/server#domain-unifier-services) — The BS-based persistence that replaced PDS in practice
