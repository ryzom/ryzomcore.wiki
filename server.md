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

Source code is under `ryzom/server/src/` (one subdirectory per service) and `nelns/` (for NeLNS services: NS, AS, AES, LS, WS).

# Setup

* [Development Setup](/development) — Building and running a localhost shard
* [Production Setup](/production) — Deploying on servers
* [Service Layout](/production/service_layout) — Which services run where

# Domain Services

These run once for the entire domain (across all shards).

| Service | Description |
| --- | --- |
| **LS** — Login Service | Player authentication. Validates credentials against the web database and coordinates with WS to route players to their chosen shard. |
| **SU** — Shard Unifier | Cross-shard coordination. Character name uniqueness, character transfers, far-teleport, unified chat routing, entity location tracking, guild names, mail forwarding, and Ring session management. Modules: `character_sync`, `entity_locator`, `chat_unifier`, `name_manager`, `ring_session_manager`. |
| **BS** — Backup Service | Persistent file storage. Save, load, append, delete on behalf of all services across all shards. Character saves, guild data, AI persistent variables all go through BS to disk. Supports master/slave replication and a web interface. |

# Per-Shard Services

Each shard runs one instance of each of these (except where noted).

## Infrastructure

| Service | Description |
| --- | --- |
| **NS** — Naming Service | Service registry and discovery. All services register on startup; peers look each other up by short name. Like DNS for live services. |
| **TICKS** — Tick Service | Game loop clock. Sends synchronized tick events to all game services at ~100ms. All game state updates happen on tick boundaries. |
| **WS** — Welcome Service | Shard entry point. Receives authenticated players from LS, checks availability and player limits, selects which FES to route to (load balancing), reports shard status. |

## Game World

| Service | Description |
| --- | --- |
| [**EGS** — Entities Game Service](egs) | Central game logic. Player characters, inventories, skills, combat, crafting, harvesting, missions, guilds, teams, outposts, PvP, fame, items, phrase/sabrina action system. The largest service. |
| **AIS** — AI Service *(1+)* | NPC and creature behaviour. Typically one per continent. Loads World Editor primitives, spawns NPC groups and fauna, runs event/action state machines, executes [AI script](/world_editor/ai_script) bytecode, handles aggro, pathfinding, and movement. |
| **GPMS** — Global Position Manager | Entity position tracking and vision. Authoritative positions, movement validation, PACS cell assignment, vision delta computation (which entities each player can see). |
| [**FS** — Frontend Service](fes) *(1+)* | Network gateway to clients. Clients are distributed across FES instances. Handles the UDP/QUIC protocol, decodes client actions (position, combat, chat), routes impulses to backend services, sends vision updates and database changes back. |
| **IOS** — Input Output Service | Chat and localization. Routes all chat channels (say, shout, team, guild, region, universe), manages dynamic string translation (phrase resolution, parameter substitution, conditional clauses), bot name resolution. Hot-reloads translations via `reload`. |

## Ring (Ryzom Ring)

| Service | Description |
| --- | --- |
| **DSS** — Dynamic Scenario Service | Ring scenario management. Server edition and animation modules — scenario loading, act transitions, entity placement, Lua-to-AI-script translation, Adventure Master controls. |
| **SBS** — Session Browser Server *(1+)* | Ring session browser. Runs alongside each FES. TCP interface for clients to browse, join, and manage Ring scenarios. |

## Optional Shard Services

| Service | Description |
| --- | --- |
| **MFS** — Mail Forum Service | In-game mail and guild forum backend. File-based storage, web interface for the client's embedded browser. |
| **MOS** — Monitor Service | Debug entity viewer. TCP server streaming entity positions from the mirror to external monitor clients for a real-time overhead view. MySQL login auth. |
| **LGS** — Logger Service | Structured event logging. Receives game events (combat, items, character actions) for later GM investigation. |
| **LAS** — Log Analyser Service | Log query engine. Runs analysis queries in background threads, returns paginated results. |
| **PDS** — Persistent Data Service | Structured persistent data storage. Manages typed PDR-format data with transactional updates for EGS character and guild saves. |
| **EVS** — Entity View Service | Debug entity data viewer. Network interface to query entity information from the mirror. |

# Per-Machine Services

| Service | Scope | Description |
| --- | --- | --- |
| **MS** — Mirror Service | One per machine per shard | Shared-memory data synchronization. Provides a Structure-of-Arrays dataset in shared memory that local services read and write directly. Changes are mirrored to MS instances on other machines via network. Stores entity properties (position, HP, visual properties, etc.) and fame tables. |
| **AES** — Admin Executor Service | One per machine per domain | Local machine manager. Launches, monitors, and kills services. Reports machine stats (CPU, memory, disk) to AS. |

# Administration

| Service | Description |
| --- | --- |
| **AS** — Admin Service | Central admin interface. Web administration, aggregates status from AES instances, routes admin commands. |
| **RAS** — Ryzom Admin Service | Extended admin host. Module-based service that loads admin and command executor modules. Acts as AS+AES combined when the NeLNS split isn't used. Short name configurable. |
| **PATCHMAN** | Server-side patch distribution. Deploys updated binaries and data to shard machines. See [Install Patchman](/production/install_patchman). |
| **PDSS** — PD Support Service | Module host for persistent data utilities and reference building. Short name configurable. |
| **GUS** — General Utilities Service | Generic module host. Empty service shell that loads modules via singleton registry. Short name configurable. |

# Not Used in Production

| Service | Description |
| --- | --- |
| **AGS** | Test service for the old "action game service" prototype |
| **AIDS** | Legacy AI data loading (merged into AIS) |
| **SS** | Offline simulation for testing without a full shard |
| **TTS** | Automated testing tool service |
| **RBS** | Builds reference snapshots from persistent data |

# See also

* [NeL Net](/nel/net) — The networking library all services are built on
* [How to Create a Service](/nel/net/service_create) — Building your own service
* [Basic Architecture of the Ryzom Services](/drafts/architecture_ryzom_services) — Overview of service interactions
* [Shard Commands](/live/shard_commands) — Runtime commands for managing a live shard
* [Client Reference](/client) — The other end of the FES connection
