---
title: Ryzom Core Server Reference
description: Programming reference for all shard services
published: true
date: 2023-03-18T00:57:16.605Z
tags:
editor: markdown
dateCreated: 2019-12-13T00:40:41.205Z
---

A Ryzom Core deployment consists of services at three scopes: **domain** (unifier) services shared across all shards, **shard** services that make up one game world, and **machine** services that run on every physical server. Services communicate via NeL's unified network (layer 5) and discover each other through the Naming Service. All services are built on `NLNET::IService`.

Source code is under `ryzom/server/src/` (one subdirectory per service). The NS, WS, and RAS services are Ryzom-customized copies of the generic NeLNS services under `nelns/` (naming_service, welcome_service, admin_service). The Ryzom versions add configurable short/long names and game-specific functionality (e.g. player limits, FES load balancing, admin modules). AES is used directly from NeLNS. The NeLNS LS (login_service) is replaced by a login module inside SU, though WS can still connect to a standalone LS if configured.

# Setup

* [Development Setup](/development) — Building and running a localhost shard
* [Production Setup](/production) — Deploying on servers
* [Service Layout](/production/service_layout) — Which services run where

# Domain (Unifier) Services

These run once for the entire domain, shared across all shards.

| Service | Description |
| --- | --- |
| **SU** — Shard Unifier | Cross-shard coordination and player authentication. Includes a login service module that replaces the standalone NeLNS LS. Character name uniqueness, character transfers, far-teleport, unified chat routing, entity location tracking, guild names, mail forwarding, and Ring session management. Modules: `login_service`, `character_sync`, `entity_locator`, `chat_unifier`, `name_manager`, `ring_session_manager`. |
| **BS** — Backup Service *(2+)* | Persistent file storage. Save, load, append, delete on behalf of all services across all shards. Character saves, guild data, AI persistent variables all go through BS to disk. Typically runs as a master (`bms_master`) plus a dedicated backup for logs (`backup_lgs`). Supports master/slave replication and a web interface. |
| **LGS** — Logger Service *(1+)* | Structured event logging. Receives game events from all shards (combat, items, character actions) for later GM investigation. |
| **MFS** — Mail Forum Service | In-game mail and guild forum backend. File-based per-player mail and per-guild forum storage, with a web interface for the client's embedded browser. |
| **RAS** — Ryzom Admin Service | Runs as `AS`. Module-based service that loads admin and command executor modules. Acts as AS+AES combined when the NeLNS split isn't used. |

# Per-Shard Services

Each shard runs one instance of each of these (except where noted). A Ring shard runs the same set plus DSS.

## Infrastructure

| Service | Description |
| --- | --- |
| **NS** — Naming Service | Service registry and discovery. All services register on startup; peers look each other up by short name. Like DNS for live services. |
| **TICKS** — Tick Service | Game loop clock. Sends synchronized tick events to all game services at ~100ms. All game state updates happen on tick boundaries. |
| **WS** — Welcome Service | Shard entry point. Receives authenticated players from SU, checks availability and player limits, selects which FES to route to (load balancing), reports shard status. |

## Game World

| Service | Description |
| --- | --- |
| [**EGS** — Entities Game Service](egs) | Central game logic. Player characters, inventories, skills, combat, crafting, harvesting, missions, guilds, teams, outposts, PvP, fame, items, phrase/sabrina action system. The largest service. |
| **AIS** — AI Service *(1+)* | NPC and creature behaviour. Typically one per continent (e.g. 8 on a main shard, 1 on a Ring shard). Loads World Editor primitives, spawns NPC groups and fauna, runs event/action state machines, executes [AI script](/world_editor/ai_script) bytecode, handles aggro, pathfinding, and movement. |
| **GPMS** — Global Position Manager | Entity position tracking and vision. Authoritative positions, movement validation, PACS cell assignment, vision delta computation (which entities each player can see). |
| [**FS** — Frontend Service](fes) *(1+)* | Network gateway to clients. Clients are distributed across FES instances. Handles the UDP/QUIC protocol, decodes client actions (position, combat, chat), routes impulses to backend services, sends vision updates and database changes back. |
| **IOS** — Input Output Service | Chat and localization. Routes all chat channels (say, shout, team, guild, region, universe), manages dynamic string translation (phrase resolution, parameter substitution, conditional clauses), bot name resolution. Hot-reloads translations via `reload`. |
| **SBS** — Session Browser Server *(1+)* | Ring session browser. Runs alongside each FES. TCP interface for clients to browse, join, and manage Ring scenarios. |

## Ring Shard Only

| Service | Description |
| --- | --- |
| **DSS** — Dynamic Scenario Service | Ring scenario management. Server edition and animation modules — scenario loading, act transitions, entity placement, Lua-to-AI-script translation, Adventure Master controls. |

# Per-Machine Services

| Service | Scope | Description |
| --- | --- | --- |
| **MS** — Mirror Service | One per machine per shard | Shared-memory data synchronization. Provides a Structure-of-Arrays dataset in shared memory that local services read and write directly. Changes are mirrored to MS instances on other machines via network. Stores entity properties (position, HP, visual properties, etc.) and fame tables. |
| **AES** — Admin Executor Service | One per machine per domain | Local machine manager. Launches, monitors, and kills services. Reports machine stats (CPU, memory, disk) to AS/RAS. AES itself does not appear in admin service listings since it is the process that manages all other services on the machine. |

# Other Services

| Service | Description |
| --- | --- |
| **AS** — Admin Service | NeLNS central admin interface. Web administration, aggregates status from AES instances, routes admin commands. In Ryzom deployments this role is typically filled by RAS. |
| **PATCHMAN** | Server-side patch distribution. Deploys updated binaries and data to shard machines. See [Install Patchman](/production/install_patchman). |
| **MOS** — Monitor Service | Debug entity viewer. TCP server streaming entity positions from the mirror to external monitor clients for a real-time overhead view. MySQL login auth. |
| **LAS** — Log Analyser Service | Log query engine. Runs analysis queries in background threads, returns paginated results. |
| **PDS** — Persistent Data Service | Typed column-store database service. EGS and IOS connect via `CPDSLib` (in `pd_lib/`), send an XML schema, then stream row-level updates. PDS stores data in typed tables, tracks timestamped deltas, and coordinates with RBS for snapshots. In practice, `CPDSLib` defaults to local/standalone mode (`_UsePDS = false`) and saves via BS instead, so PDS does not run in production. The code-generated `*_pd.h` classes (guilds, missions, fame) still use the `pd_lib` API regardless. |
| **EVS** — Entity View Service | Debug entity data viewer. Network interface to query entity information from the mirror. |
| **PDSS** — PD Support Service | Generic module host, functionally identical to GUS. Just a different default service name. Only loads the admin module. Not running in production. Short name configurable. |
| **GUS** — General Utilities Service | Generic module host. Empty service shell that loads modules via singleton registry. Short name configurable. |

# Not Used in Production

| Service | Description |
| --- | --- |
| **AGS** | Early (2002) test harness for spawning and moving NPC actors via GPMS/EGS. Precursor to what became AIS. Uses the pre-`CEntityId` `Sid` class. Commented out of the build. |
| **AIDS** | AI data compiler/dispatcher. Parsed World Editor primitives into binary AI data and sent it to AIS instances via network messages. Designed for a split architecture where data compilation and runtime AI were separate services. Merged into AIS, which now loads primitives directly. |
| **SS** | Ring load testing tool. Simulates multiple editors and clients connecting to Ring sessions. |
| **TTS** | Combat balance testing tool (2002). Loads `.combat_test` sheets, spawns fake players via EGS, makes them fight using sabrina sentences, and writes detailed per-action statistics to `testSessionReport.txt`. Requires special EGS message handlers (`SPAWN_TEST_PLAYER`, `TEST_TOOL_ENGAGE_COMBAT`) that may no longer exist. Commented out of the build. |
| **RBS** | Builds reference snapshots from persistent data |

# See also

* [NeL Net](/nel/net) — The networking library all services are built on
* [How to Create a Service](/nel/net/service_create) — Building your own service
* [Basic Architecture of the Ryzom Services](/drafts/architecture_ryzom_services) — Overview of service interactions
* [Shard Commands](/live/shard_commands) — Runtime commands for managing a live shard
* [Client Reference](/client) — The other end of the FES connection
