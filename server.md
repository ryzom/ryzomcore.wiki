---
title: Ryzom Core Server Reference
description: Programming reference for all shard services
published: true
date: 2023-03-18T00:57:16.605Z
tags:
editor: markdown
dateCreated: 2019-12-13T00:40:41.205Z
---

A Ryzom Core deployment consists of services at three scopes: **domain** services shared across all shards, **shard** services that make up one game world, and **machine** services that run on every physical server. Services communicate via NeL's unified network (layer 5) and discover each other through the Naming Service. All services are built on `NLNET::IService`.

All source paths below are relative to `ryzom/server/src/` unless noted otherwise.

# Setup

* [Development Setup](/development) — Building and running a localhost shard
* [Production Setup](/production) — Deploying on servers
* [Service Layout](/production/service_layout) — Which services run where

# Domain Services

These run once for the entire domain (across all shards).

| Service | Source | Description |
| --- | --- | --- |
| **LS** — Login Service | `nelns/login_service/` | Player authentication. Validates credentials against the web database and coordinates with WS to route players to their chosen shard. |
| **SU** — Shard Unifier | `shard_unifier_service/` | Cross-shard coordination. Character name uniqueness, character transfers, far-teleport, unified chat routing, entity location tracking, guild names, mail forwarding, and Ring session management. Modules: `character_sync`, `entity_locator`, `chat_unifier`, `name_manager`, `ring_session_manager`. |

# Per-Shard Services

Each shard runs one instance of each of these (except where noted).

## Infrastructure

| Service | Source | Description |
| --- | --- | --- |
| **NS** — Naming Service | `ryzom_naming_service/` | Service registry and discovery. All services register on startup; peers look each other up by short name. Like DNS for live services. |
| **TICKS** — Tick Service | `tick_service/` | Game loop clock. Sends synchronized tick events to all game services at ~100ms. All game state updates happen on tick boundaries. |
| **BS** — Backup Service | `backup_service/` | Persistent file storage. Save, load, append, delete on behalf of all services. Character saves, guild data, AI persistent variables all go through BS to disk. Supports master/slave replication and a web interface. |
| **WS** — Welcome Service | `ryzom_welcome_service/` | Shard entry point. Receives authenticated players from LS, checks availability and player limits, selects which FES to route to (load balancing), reports shard status. |

## Game World

| Service | Source | Description |
| --- | --- | --- |
| **EGS** — Entities Game Service | `entities_game_service/` | Central game logic. Player characters, inventories, skills, combat, crafting, harvesting, missions, guilds, teams, outposts, PvP, fame, items, phrase/sabrina action system. The largest service. ([Reference](egs)) |
| **AIS** — AI Service *(1+)* | `ai_service/` | NPC and creature behaviour. Typically one per continent. Loads World Editor primitives, spawns NPC groups and fauna, runs event/action state machines, executes [AI script](/world_editor/ai_script) bytecode, handles aggro, pathfinding, and movement. |
| **GPMS** — Global Position Manager | `gpm_service/` | Entity position tracking and vision. Authoritative positions, movement validation, PACS cell assignment, vision delta computation (which entities each player can see). |
| **FS** — Frontend Service *(1+)* | `frontend_service/` | Network gateway to clients. Clients are distributed across FES instances. Handles the UDP/QUIC protocol, decodes client actions (position, combat, chat), routes impulses to backend services, sends vision updates and database changes back. ([Reference](fes)) |
| **IOS** — Input Output Service | `input_output_service/` | Chat and localization. Routes all chat channels (say, shout, team, guild, region, universe), manages dynamic string translation (phrase resolution, parameter substitution, conditional clauses), bot name resolution. Hot-reloads translations via `reload`. |

## Ring (Ryzom Ring)

| Service | Source | Description |
| --- | --- | --- |
| **DSS** — Dynamic Scenario Service | `dynamic_scenario_service/` | Ring scenario management. Server edition and animation modules — scenario loading, act transitions, entity placement, Lua-to-AI-script translation, Adventure Master controls. |
| **SBS** — Session Browser Server *(1+)* | `session_browser_server/` | Ring session browser. Runs alongside each FES. TCP interface for clients to browse, join, and manage Ring scenarios. |

## Optional Shard Services

| Service | Source | Description |
| --- | --- | --- |
| **MFS** — Mail Forum Service | `mail_forum_service/` | In-game mail and guild forum backend. File-based storage, web interface for the client's embedded browser. |
| **MOS** — Monitor Service | `monitor_service/` | Debug entity viewer. TCP server streaming entity positions from the mirror to external monitor clients for a real-time overhead view. MySQL login auth. |
| **LGS** — Logger Service | `logger_service/` | Structured event logging. Receives game events (combat, items, character actions) for later GM investigation. |
| **LAS** — Log Analyser Service | `log_analyser_service/` | Log query engine. Runs analysis queries in background threads, returns paginated results. |
| **PDS** — Persistent Data Service | `persistant_data_service/` | Structured persistent data storage. Manages typed PDR-format data with transactional updates for EGS character and guild saves. |
| **EVS** — Entity View Service | `entity_view_service/` | Debug entity data viewer. Network interface to query entity information from the mirror. |

# Per-Machine Services

| Service | Source | Scope | Description |
| --- | --- | --- | --- |
| **MS** — Mirror Service | `mirror_service/` | One per machine per shard | Shared-memory data synchronization. Provides a Structure-of-Arrays dataset in shared memory that local services read and write directly. Changes are mirrored to MS instances on other machines via network. Stores entity properties (position, HP, visual properties, etc.) and fame tables. |
| **AES** — Admin Executor Service | `nelns/admin_executor_service/` | One per machine per domain | Local machine manager. Launches, monitors, and kills services. Reports machine stats (CPU, memory, disk) to AS. |

# Administration

| Service | Source | Description |
| --- | --- | --- |
| **AS** — Admin Service | `nelns/admin_service/` | Central admin interface. Web administration, aggregates status from AES instances, routes admin commands. |
| **RAS** — Ryzom Admin Service | `ryzom_admin_service/` | Extended admin host. Module-based service that loads admin and command executor modules. Acts as AS+AES combined when the NeLNS split isn't used. Short name configurable. |
| **PATCHMAN** | `patchman_service/` | Server-side patch distribution. Deploys updated binaries and data to shard machines. See [Install Patchman](/production/install_patchman). |
| **PDSS** — PD Support Service | `pd_support_service/` | Module host for persistent data utilities and reference building. Short name configurable. |
| **GUS** — General Utilities Service | `general_utilities_service/` | Generic module host. Empty service shell that loads modules via singleton registry. Short name configurable. |

# Not Used in Production

| Short name | Source | Description |
| --- | --- | --- |
| `AGS` | `ags_test/` | Test service for the old "action game service" prototype |
| `AIDS` | `ai_data_service/` | Legacy AI data loading (merged into AIS) |
| `SS` | `simulation_service/` | Offline simulation for testing without a full shard |
| `TTS` | `testing_tool_service/` | Automated testing tool service |
| `RBS` | `pd_reference_builder/` | Builds reference snapshots from persistent data |

# See also

* [NeL Net](/nel/net) — The networking library all services are built on
* [How to Create a Service](/nel/net/service_create) — Building your own service
* [Basic Architecture of the Ryzom Services](/drafts/architecture_ryzom_services) — Overview of service interactions
* [Shard Commands](/live/shard_commands) — Runtime commands for managing a live shard
* [Client Reference](/client) — The other end of the FES connection
