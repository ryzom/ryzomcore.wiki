---
title: Ryzom Core Server Reference
description: Programming reference for all shard services
published: true
date: 2023-03-18T00:57:16.605Z
tags:
editor: markdown
dateCreated: 2019-12-13T00:40:41.205Z
---

A Ryzom Core shard is a set of cooperating services that together run one game world. Services communicate via NeL's unified network system (layer 5), discover each other through the Naming Service, and synchronize game state through the Mirror Service and Tick Service. All services are built on `NLNET::IService`.

This page lists every service in the codebase with its short name, source location, and what it actually does.

# Setup

* [Development Setup](/development) — Building and running a localhost shard
* [Production Setup](/production) — Deploying on servers
* [Service Layout](/production/service_layout) — Which services run where

# How a Shard Fits Together

```
                     ┌──────────┐
                     │    LS    │  Login Service (authenticates players)
                     └────┬─────┘
                          │
                     ┌────▼─────┐
     ┌───────────────│    WS    │  Welcome Service (routes to FES)
     │               └──────────┘
     │
┌────▼─────┐    ┌──────────┐    ┌──────────┐
│  FES (1) │◄──►│   GPMS   │◄──►│   EGS    │
│  FES (2) │    │ positions │    │ gameplay │
└────┬─────┘    └──────────┘    └────┬─────┘
     │                               │
     │          ┌──────────┐    ┌────▼─────┐
     │          │   IOS    │◄──►│ AIS (1+) │
     │          │chat/i18n │    │    AI    │
     │          └──────────┘    └──────────┘
     │
     │  ┌──────────┐  ┌──────────┐  ┌──────────┐
     └──│  TICKS   │  │    MS    │  │    BS    │
        │  timing  │  │  mirror  │  │  backup  │
        └──────────┘  └──────────┘  └──────────┘
```

All services register with **NS** (Naming Service). **MS** (Mirror Service) runs one per physical machine. **AES** runs one per machine for administration. **TICKS** drives the game loop clock. **BS** handles persistent file storage.

# Core Shard Services

These services are required for a functioning shard.

## NS — Naming Service

| | |
| --- | --- |
| **Short name** | `NS` |
| **Source** | `ryzom/server/src/ryzom_naming_service/` (wraps `nelns/naming_service/`) |
| **Purpose** | Service registry and discovery. All services connect to NS on startup and register their name and address. Other services look up peers by short name through NS. Like DNS, but for live services within a shard. |

## TICKS — Tick Service

| | |
| --- | --- |
| **Short name** | `TICKS` |
| **Source** | `ryzom/server/src/tick_service/` |
| **Purpose** | Drives the game loop clock. Sends synchronized tick events to all game services at a fixed rate (~100ms). All game state updates happen on tick boundaries to ensure consistency across services. |

## MS — Mirror Service

| | |
| --- | --- |
| **Short name** | `MS` |
| **Source** | `ryzom/server/src/mirror_service/` |
| **Purpose** | Shared-memory data synchronization. One MS per physical machine. Provides a Structure-of-Arrays dataset in shared memory that local services (EGS, GPMS, AIS, IOS, FES) read and write directly. Changes are mirrored across machines via network. Stores entity properties (position, visual properties, HP, etc.), fame tables, and other per-entity data. |

## BS — Backup Service

| | |
| --- | --- |
| **Short name** | `BS` |
| **Source** | `ryzom/server/src/backup_service/` |
| **Purpose** | Persistent file storage for all shard data. Handles save, load, append, and delete operations on behalf of other services. Character saves, guild data, AI script persistent variables — everything goes through BS to disk. Supports master/slave replication. Also provides a Layer 3 callback server and web interface. |

# Gameplay Services

These services implement the game world.

## EGS — Entities Game Service

| | |
| --- | --- |
| **Short name** | `EGS` |
| **Source** | `ryzom/server/src/entities_game_service/` |
| **Purpose** | The central game logic service. One per shard. Manages player characters, inventories, skills, combat resolution, crafting, harvesting, missions, guilds, teams, outposts, PvP, fame, item creation/destruction, player database properties, and the phrase/sabrina action system. Communicates with AIS for AI-related game events (like `send_message` actions). The largest and most complex service. |

* [EGS Reference](egs)

## AIS — AI Service

| | |
| --- | --- |
| **Short name** | `AIS` |
| **Source** | `ryzom/server/src/ai_service/` |
| **Purpose** | Manages all NPC and creature behaviour. One or more per shard (typically one per continent). Loads World Editor primitives, spawns NPC groups and fauna, runs the event/action state machines, executes [AI script](/world_editor/ai_script) bytecode, handles aggro, pathfinding, movement, and NPC visual properties. Communicates with EGS for game events and combat. |

## GPMS — Global Position Manager Service

| | |
| --- | --- |
| **Short name** | `GPMS` |
| **Source** | `ryzom/server/src/gpm_service/` |
| **Purpose** | Entity position tracking and vision management. One per shard. Maintains the authoritative position of all entities, validates movement, computes PACS cell assignments, and determines which entities are visible to which players (vision delta system). Writes position and cell data to the mirror. |

## FES — Frontend Service

| | |
| --- | --- |
| **Short name** | `FS` |
| **Source** | `ryzom/server/src/frontend_service/` |
| **Purpose** | Network gateway between clients and the shard. One or more per shard (clients are distributed across FES instances). Handles the UDP/QUIC connection protocol, decodes client action packets (position updates, combat actions, chat), routes them to backend services as impulse messages, and sends vision updates and database property changes back to clients. |

* [FES Reference](fes)

## IOS — Input Output Service

| | |
| --- | --- |
| **Short name** | `IOS` |
| **Source** | `ryzom/server/src/input_output_service/` |
| **Purpose** | Chat, localization, and string management. One per shard. Routes all chat messages (say, shout, team, guild, region, universe channels), manages the dynamic string system for server-side localized text (phrase resolution, parameter substitution, conditional clauses), and handles bot name resolution. Also processes the `reload` command to hot-reload translation files. |

# Connection Services

These handle player authentication and shard access.

## LS — Login Service

| | |
| --- | --- |
| **Short name** | `LS` |
| **Source** | `nelns/login_service/` |
| **Purpose** | Player authentication. One globally (shared across all shards). Validates login credentials against the web database, manages user accounts, and coordinates with WS to route authenticated players to their chosen shard. |

## WS — Welcome Service

| | |
| --- | --- |
| **Short name** | `WS` |
| **Source** | `ryzom/server/src/ryzom_welcome_service/` (wraps `nelns/welcome_service/`) |
| **Purpose** | Shard entry point. One per shard. Receives authenticated players from LS, checks shard availability and player limits, selects which FES to route the player to (load balancing), and sends the FES address back to the client. Also reports shard online/offline status. |

## SU — Shard Unifier Service

| | |
| --- | --- |
| **Short name** | `SU` |
| **Source** | `ryzom/server/src/shard_unifier_service/` |
| **Purpose** | Cross-shard coordination. One globally. Handles character name uniqueness across shards, character transfers and far-teleport between shards, unified chat routing, entity location tracking, guild name management, mail forwarding, and Ring session management. Contains modules: `character_sync`, `entity_locator`, `chat_unifier`, `name_manager`, `ring_session_manager`. |

# Administration Services

## AS — Admin Service

| | |
| --- | --- |
| **Short name** | `AS` |
| **Source** | `nelns/admin_service/` |
| **Purpose** | Central administration interface. One per shard. Provides the web administration interface, aggregates status from all AES instances, and routes admin commands to services. |

## AES — Admin Executor Service

| | |
| --- | --- |
| **Short name** | `AES` |
| **Source** | `nelns/admin_executor_service/` |
| **Purpose** | Local machine manager. One per physical server. Launches, monitors, and kills services on its machine. Reports machine-level stats (CPU, memory, disk) to AS. Executes admin commands on local services. |

## RAS — Ryzom Admin Service

| | |
| --- | --- |
| **Short name** | varies (configurable) |
| **Source** | `ryzom/server/src/ryzom_admin_service/` |
| **Purpose** | Extended administration host. Generic module-based service that loads admin and command executor modules. Acts as AS+AES combined in configurations where the NeLNS split isn't used. |

# Ring Services

## DSS — Dynamic Scenario Service

| | |
| --- | --- |
| **Short name** | `DSS` |
| **Source** | `ryzom/server/src/dynamic_scenario_service/` |
| **Purpose** | Ryzom Ring scenario management. Runs the server edition and animation modules for Ring sessions — handles scenario loading, act transitions, entity placement, NPC scripting (Lua-to-AI-script translation), and Adventure Master controls. |

## SBS — Session Browser Server

| | |
| --- | --- |
| **Short name** | `SBS` |
| **Source** | `ryzom/server/src/session_browser_server/` |
| **Purpose** | Ring session browser. Runs alongside each FES. Provides the TCP interface for clients to browse, join, and manage Ring scenarios and sessions. |

# Utility Services

## MFS — Mail Forum Service

| | |
| --- | --- |
| **Short name** | `MFS` |
| **Source** | `ryzom/server/src/mail_forum_service/` |
| **Purpose** | In-game mail and guild forum backend. Manages per-player mail storage and per-guild forum threads as files on disk. Provides a web interface for session-based mail/forum access from the client's embedded browser. |

## MOS — Monitor Service

| | |
| --- | --- |
| **Short name** | `MOS` |
| **Source** | `ryzom/server/src/monitor_service/` |
| **Purpose** | Debug/admin entity viewer. Opens a TCP callback server that external monitor clients connect to (with MySQL-based login authentication). Reads entity positions from the mirror and streams them to connected monitor clients for a real-time overhead view of the shard. |

## LGS — Logger Service

| | |
| --- | --- |
| **Short name** | `LGS` |
| **Source** | `ryzom/server/src/logger_service/` |
| **Purpose** | Structured event logging. Receives log events from game services (EGS combat logs, item transactions, character actions, etc.) and stores them for later analysis. Supports log queries for GM investigation. |

## LAS — Log Analyser Service

| | |
| --- | --- |
| **Short name** | `LAS` |
| **Source** | `ryzom/server/src/log_analyser_service/` |
| **Purpose** | Log query engine. Runs analysis queries against log files in background threads and returns paginated results. Used by GMs and administrators to search through game event history. |

## PDS — Persistent Data Service

| | |
| --- | --- |
| **Short name** | `PDS` |
| **Source** | `ryzom/server/src/persistant_data_service/` |
| **Purpose** | Structured persistent data storage with database abstraction. Manages typed persistent data (PDR format) with transactional updates. Provides the database backend for the persistent data system used by EGS for character and guild saves. |

## PDSS — PD Support Service

| | |
| --- | --- |
| **Short name** | varies (configurable) |
| **Source** | `ryzom/server/src/pd_support_service/` |
| **Purpose** | Generic module host for persistent data utilities. Loads admin and support modules for PD data management and reference building. |

## PATCHMAN — Patchman Service

| | |
| --- | --- |
| **Short name** | `PATCHMAN` |
| **Source** | `ryzom/server/src/patchman_service/` |
| **Purpose** | Server-side patch distribution. Manages deployment of updated service binaries and data files to shard machines. See [Install Patchman](/production/install_patchman) and [Deploy Server Patch](/production/deploy_server_patch). |

## GUS — General Utilities Service

| | |
| --- | --- |
| **Short name** | varies (configurable) |
| **Source** | `ryzom/server/src/general_utilities_service/` |
| **Purpose** | Generic module host service. An empty service shell that loads modules via the singleton registry. Used to run miscellaneous utility modules without creating a dedicated service executable. |

## EVS — Entity View Service

| | |
| --- | --- |
| **Short name** | `EVS` |
| **Source** | `ryzom/server/src/entity_view_service/` |
| **Purpose** | Debug tool for viewing entity data. Provides a network interface to query detailed entity information from the mirror for debugging and GM tools. |

# Services Not Used in Production

| Short name | Source | Description |
| --- | --- | --- |
| `AGS` | `ags_test/` | Test service for the old "action game service" prototype |
| `AIDS` | `ai_data_service/` | Legacy AI data loading service (functionality merged into AIS) |
| `SS` | `simulation_service/` | Offline simulation service for testing without a full shard |
| `TTS` | `testing_tool_service/` | Automated testing tool service |
| `RBS` | `pd_reference_builder/` | Builds reference snapshots from persistent data |

# See also

* [NeL Net](/nel/net) — The networking library all services are built on
* [How to Create a Service](/nel/net/service_create) — Building your own service
* [Basic Architecture of the Ryzom Services](/drafts/architecture_ryzom_services) — Overview of service interactions
* [Shard Commands](/live/shard_commands) — Runtime commands for managing a live shard
* [Client Reference](/client) — The other end of the FES connection
