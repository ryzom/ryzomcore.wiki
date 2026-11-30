---
title: Drawing Board
description: Share, discuss, and improve on drafts and technical notes of your ideas and projects.
published: true
date: 2026-07-06T12:42:32.137Z
tags: 
editor: markdown
dateCreated: 2025-07-30T20:15:11.746Z
---

> This space is intended for anyone to share their drafts and ideas for things which could be implemented into NeL or Ryzom Core, as well as for incomplete documentation and working notes. There's no guarantee anything in this area will actually be made. The goal is to share, and improve on, ideas. Whether or not you're experienced with any particular aspect of game development, this is the place to turn your ideas into reality.
{.is-info}

# Documentation WIP
* [Tutorial Tech Tree](tutorial_roadmap): **The complete planned tutorial dependency tree and status**
* [Building Game Data](building_game_data): How to use the gamedata build pipeline
* [Shard Commands](shard_commands)

# Documentation Notes
* [Section Summaries](section_summaries)

# Useful
* [Visual Studio Settings](vs_settings): Settings to make your Visual Studio sane

# Working Drafts

* [VS2022 Targets from Linux with clang-cl](clangcl_linux_sysroot): Windows x64 cross toolchain without Wine — clang-cl and lld against a packaged MSVC + Windows SDK sysroot, linking the stock `2026q4_external_v143_x64` externals
* [Visual C++ 6.0 under Wine](vc6_wine_environment): Toolchain package for building the original CVS-era NeL with its original compiler, the counterpart of the VS2008 environment
* [Pipeline Max Design](pipeline_max_design): Codified design of the headless `.max` parser/writer — storage lifecycle, roundtrip invariants, known defects, extension rules
* [NeL Material Editor: Design](material_editor_design): Design and state of the Qt tool that opens one scene of a project at a time, shows its nodes and every material of the file, assigns materials to nodes and edits the NeL materials, in `.max` files, in the NeL sidecar beside other model files and in the extras of glTF models; the lighting of its view, its lightmap preview, and its saving. The artists' guide: [NeL Material Editor](/graphics/material_editor). Driving it from an agent: [Material Editor Control Endpoint](/development/material_editor_control)
* [NeL Material Parameters](nel_material_parameters): Reference of the NeL Material parameter set: every parameter by rollout, shader types, presets, texture slots, script versions 14 and 15
* [Max Geometry Formats](max_geometry_formats): NeL Patch Edit serialization format, etc
* [Trivia — The Karavan Ship Is a Biped](trivia_biped_ship): The ship's hover-wobble is a Character Studio walk cycle, and its hover height is the biped balance solver
* [Water Volume Color](water_volume_color): Body color under the reflection, so colored water (Prime Roots sap) survives realtime planar reflections
* [Procedural Tribe Camp Layout](/extended/procedural_tribe_camp_layout): Tribe camp layouting mechanism for implementing dynamic tribe behaviour.
* [Landscape Generator](landscape_generator): NeL landscape surface generator with interesting terrain features
* [New Roadmap](new_roadmap): **New Roadmap (for tooling, etc.)**
* [SSAO](ssao): Notes on SSAO

# Usage Notes

* [Adding NPCs and mobs](create_world_leveldesign)

# Developer Notes

* [Linear rendering](linear_rendering)
* [Swap out AI script for Lua](swap_ai_script_lua): Some notes on swapping out AI script for Lua
* [Shader Generator](shader_generator): Some notes on SPIR-V generation instead of GLSL
* [Missing Nevrax Documents](missing_docs): List of missing documentation that is known to exist
* [Quick Start v2 Notes](quick_start_v2): Development notes for the quick start scripts
* [Pipeline v4](pipeline_v4)
* [Land Export Notes](land_export_notes)
* [Compile on Ubuntu](compile_on_ubuntu)
* [PHP Errors](php_errors)
* [Setting up](setting_up)
* [Wiki](wiki): Wiki organization notes
* [Todo](todo)
* [GLSL Programs](glsl_programs)
* [Steps in building landscape](steps_building_landsape)
* [Background music notes](background_music_notes)
* [Todo Sound](todo_sound)
* [Todo VR](todo_vr)
* [List of vertex programs](list_vps)
* [Additional translations for VR](translation_vr)
* [Useful tools and libraries for shader code](shader_tools)
* [Instancing using Geometry programs](geom_instancing)
* [render_trav.cpp vertex program](render_trav_vp)
* [meshvp_wind_tree vertex program](wind_tree_vp)
* [NeL GPU program](gpu_program)
* [PACS jumping](pacs_jumping): A model for implementing jumping ingame using PACS that emphasises gameplay over realistic physics
* [Basic Architecture of the Ryzom Services](architecture_ryzom_services)
* [NeL Shaders](nel_shaders)
* [NeL Exporters](nel_exporters)
* [Automate tile border padding](tile_border_automation): Let artists author at 127/254 and pad edges in the build pipeline
* [Quad Chain](quad_chain)
* [Character Animations](character_animations)
* [Login Cookie Random Seed](login_cookie_rand_seed)
* [Entity Visual Properties: Item Limits](vp_limits)
* [Entity Type Bugs](entity_type_bugs)
* [Interactive Entities](interactive_entities)
* [Feature Wishlist](feature_wishlist)
* [NeL Material](nel_material)
* [Deploying NeL+NeLNS+Snowballs on Ubuntu 7.10](deploying_snowballs_ubuntu7)
* [MP Generator](mp_generator)
* [Pushing to production](mise_en_prod)
* [Specs of the stat tool](specs_stat_query)
* [Packages](package)

# Recycle Bin

* [NeL Descriptions](trash/nel_descriptions)
* [Create a tile bank](trash/creating_a_tile_bank)
* [Switchboard](trash/switchboard): Replace the duplication and variety of NLNET services protocols with a more cohesive design.
* [NeL AI Features](trash/features_nel_ai): Deprecated