---
title: Ryzom Postmortem - NeL
description: 
published: true
date: 2022-03-03T05:57:08.934Z
tags: 
editor: markdown
dateCreated: 2022-02-19T03:26:17.315Z
---

> Adapted from "fr dossier 2002 / 1 - Projet NeL - Generalités" and "fr dossier 2001 / Projet NEL". Text that is contained in the 2001 document, but not in the 2002 revision is struck through. Text that is new in the 2002 document is underlined.
{.is-info}

# Goal

## Objective

Research and development of technical solutions in the fields of artificial intelligence, networks and communication and 3D to overcome the obstacles to the realization of massively multi-user online worlds with high immersion and access by personal computers connected through the Internet.

## Results to be reached

To design and develop a technological platform capable of supporting a very large, massively multiplayer online universe.

## R&D

In order to achieve this, the R&D team is focusing its research on three main areas.

### 2001

Here is a summary of the research carried out _in 2001_ in each of these three teams.

#### Network and communication

- Research and development of a communication subsystem to efficiently transfer data from the server to the client PC via the Internet (research of UDP and TCP/IP solutions).
- Research and development of a technology to filter and prioritize (notion of priority) the information that must reach the client, while respecting the constraints related to bandwidth.
- Research and development of a technology to represent the position and movement of entities and distribute them to different servers.
- Research and development of a technology for interpolating and extrapolating the movement of players in order to make the animation credible.
- Research and development of a system for transmitting data from the player that manages the movements of the characters.
- ~~Research and development of a server-to-server communication technology capable of handling large volumes of data with high time constraints, in a massively online environment.~~
- Research and development of an efficient process for updating the MMO (Massively Multi-user On line) software at a large number of client installations as well as for updating the servers.

#### Artificial intelligence

- To obtain reactive and credible behaviors for a large number of entities under artificial intelligence control, within a very large universe.
- Generate an intelligent interaction between the different entities via dialogue menus.

#### 3D

- Create and represent a natural terrain with natural arches, tunnels or lakes.
- ~~Creation and representation of city streets, buildings and interiors full of decoration.~~
- Represent a number of animated and editable characters and plants with a high level of detail.
- Create an audio environment that matches the quality of the visual environment in performance, using surround technology.
- To render credible collision and path situations in natural and urban environments.

### 2002 \[\[not included in 2001 document\]\]

Here is a summary of the research that was carried out in 2002 in each of these three teams.

#### Network and communication

- Research and development of an information sharing system (database) distributed in real time between the different distributed servers.
- Research and development of a high level communication protocol allowing to exchange messages between servers of different versions.

#### Artificial intelligence

- Research and development of a filing system for the multi-agent system.
- Research and development of an operator management system for the multi-agent system.
- Research and development of a new architecture that can handle the new constraints (RAID Engine).

#### 3D

- Research and development of realistic water rendering (to model lakes, seas, rivers).
- Research and development of an optimization system for rich indoor 3D environments (streets, buildings, ...).
- Research and development of a pre-calculated shadow system based on radiosity.
- Research and development of the graphic rendering of the sky.
- Research and development of a large-scale terrain production system.
- Research and development of tools to allow non-programmers to play sounds and music as well as a realistic sound model to manage reverberations on walls and doors.

# Background of the operation

This project was born out of the coming together of the computer game and film industries. The idea is to research and develop innovative techniques that allow a level of immersion in the virtual universe without any loss of credibility (lack of fluidity or graphic inconsistency for example) and while offering a very complex realistic plant world.

# State of the art and bibliographic research

The company was created with the aim of developing massively multiplayer online entertainment products. So everything had to be developed from scratch. At the beginning of _2002_, there were only 3 competing products, Ultima Online, Everquest and Asheron's Call. The most successful project was Everquest, _the same as in 2001_.

_The state of the art in 2002 is very similar to 2001 because the competition doesn't let out any information about their research and technological choices. So we can only base ourselves on our own research done in 2001._

~~Concerning 3D, in classic offline games, the number of users is limited, the game follows a pre-defined scenario. This allows the complexity of the scene to be controlled at all times and the number of polygons to be displayed to be predictable. With the advent of online games, players can move anywhere they want. The number of players in a given location is therefore totally unpredictable, making it impossible to predict the number of polygons that will need to be displayed. Competitors have therefore chosen to reduce the number of polygons on the characters and on the field to the maximum. This leads to a very low graphic quality and when there are many players in the same place, the display becomes slow.~~

~~The constraint of artificial intelligence in offline games is often reduced because the number of bots to manage is low, never more than 1000. Under these conditions, it is possible to develop intelligent algorithms without too much trouble. In online games, the servers must be able to handle several tens of thousands of bots. Competitors have therefore simplified the system to the point of simple state machines to avoid server overload.  This makes the bots very predictable, not very credible and therefore not interesting for the players.~~

~~Server architectures in competitive online games are based on geography. Each server manages a static and predefined part of the universe. This causes big load problems when many players decide to go to the same place. With this architecture, it is also impossible to chat with players who are in another zone managed by another server. Another problem is the "teleportation" of players over a few meters due to lost messages. This breaks the immersion of the player and the credibility of the universe.~~

~~In the competition, there are 2 systems for updating clients. The first one consists in sending all the files that are different between the client and the server. When a big file has to be changed, even by one byte, it will have to be resent, which leads to unnecessary high throughput. The other system is based on differences. With each new version, a file is created containing the differences between the old version and the new version. The problem is when a player has not played for a long time, he has to get all the versions to get the final version.~~
 
~~Here are 2 pictures, one of Everquest and one of Ryzom:~~

~~**EverQuest**: You see a beach, the dunes are very square and not at all natural. The trees are all the same and not very detailed. The buildings in the distance are very simplistic.~~

![everquest.jpg](/postmortem/nel/everquest.jpg)

~~**Ryzom**: The terrain is much more curved, we have a much more distant vision, the buildings are complex and the characters very detailed.~~

![ryzom.jpg](/postmortem/nel/ryzom.jpg)

# Problems to be solved

The difficulties to resolve are most of the time related to constraints that can be listed by area:

## Network and communication

- ~~Incoming and outgoing download streams should not exceed 16 kbits per second per player.~~
- Distributed systems split applications across multiple servers. A reliable, real-time solution is needed to share the millions of pieces of information.
- Data rate limited to 100 Mbits per second for connections between servers.
- The servers are supposed to be PCs with dual INTEL 2GHz processors running Linux.
- ~~The servers responsible for managing client connections must support at least 1000 clients, each of which can send and receive 10 packets per second with an average size of 1.6 kbits.~~

## Artificial intelligence

- The requirements have been revised upwards *\[\[from 10,000\]\]* and the system will have to be able to manage at least 75,000 intelligent entities per server in real time, knowing that a server is equivalent in power to a PC equipped with a dual INTEL 2GHz processor.
- ~~Data transfer to the client machine is not guaranteed.~~
- Have a result that looks intelligent and consistent to the players.
- Be able to easily create new complex and predictable behaviors.

## 3D

- A complex scene with moving entities must be able to move smoothly on the screen, knowing that the minimum specifications required include a 1GHz processor with 256 MB of Ram.
- ~~The information needed to represent a universe, based on a new technology, had to be developed by 3D experts within a reasonable time frame.~~
- ~~A very fast collision system allowing collisions between mathematical surfaces and characters had to be designed, tested and implemented.~~
- The system must work on the majority of PC based machines despite the different standards and the very variable power of the machines.

# 2001 \[\[not included in 2002 document\]\]

## Description of work — Difficulties encountered

Here is the content of the work carried out during the year 2001, in the three branches of our research and development activity:

### Network and communication

#### Communication between the server and the client.

- Research into different methods used for Multi-User products. \[GDC2000\]
- Network throughput analysis for PC based on different packet sizes.
- Implementation of a TCP/IP solution followed by evaluation tests leading to a failure resulting in rejection of this solution.
- Design and implementation of a UDP solution followed by an evaluation protocol.
- The most important solution requirements include handling a very large number of small data packets, controlling packet loss and handling a large number of TCP/IP connections and their CPU monitoring.

#### Data filtering

- Initial system design, implementation, experimentation, iterative analysis and evolution.
- The most important solutions requirements include the use of a CPU that minimizes UDP packet loss, which is related to the quality of the filtering algorithm (which translates into the quality of the picture that is displayed on the client).

#### Position management

- Initial system design, implementation, experimentation, iterative analysis and evolution.
- The most important solution requirements concern the data structure for collision management, the use of a CPU for collision management and universe composition, and the bandwidth management for the LAN server.

#### Representation of movements on the client side
- Design of the initial system, implementation, experimentation, iterative analysis and evolution.
- The most important solution requirements concern the quality of the animation (the universe is virtual but must not lose its credibility at any time, this concept being fundamental to the success of the project), the filtered data and UDP packet losses, the controlled actions (punch and backward movement, for example). [Kansal]

#### Character control

- Research via prototype developments on "point and click" and "direct control" systems.
- The most important solution requirements concern an intuitive control system and the bandwidth requirements for transmitting information to the server.

#### Server-to-Server Communication

- Iterative development and further evolution of a communication system capable of handling the data rate required for massively online worlds.

#### Updating client systems

- Consider the different possibilities to optimize the distribution of the program updates and the data of the client system. One solution is to use the rsync software [Tridgell] which offers the advantages of the 2 traditional systems currently used in the industry.

### Artificial intelligence

- The team has chosen to develop a multi-agent infrastructure and an implementation of the component requiring the assembly of complex and intelligent entities. A lot of work has been done in the past in the field of multi-agent systems research. However, no one has ever succeeded in applying these systems to the types of problems posed by massively online worlds.
- The R&D work is iterative. The procedure includes the use of a "client" tool specifically developed to display and analyze the parameters inherent to each character. This allows for testing the behavior of the entities and reworking the systems based on the results.
- The team works closely with the ANIMAT LAB research lab on many of the more complicated problems they face.

### 3D

Using the results of cutting-edge research as a starting point, the team specified and implemented a graphics engine infrastructure, creating a set of core technologies and data production tools.

#### Rendering at the terrain level

The 3D team has developed a new terrain entirely representing a natural and virtual environment.
The less obvious difficulties to overcome are :
- Representation of mathematical surfaces
- Lighting
- Data generation and CPU load

Asset production has been a very challenging part of the development, requiring a re-design of some of the principles of the mathematical surface representation.

A few additional features were studied, some of which were adopted (such as water, clouds (see executable appendix/exe/clouds.exe) and grass) and some of which were not (such as open windows in a terrain using "portal" technology).

#### Streets and buildings

The most difficult challenge in terms of quality was the lighting (how to achieve a real-time rendering of indoor scenes equivalent to that of outdoor scenes, considering the difficulties related to the alternation of day/night, the movement of light sources, etc.).

The technical challenge was also to simplify very complex scenes for the rendering as well as to dynamically load scenes requiring large amounts of data without impacting the smoothness of the picture (see the video appendix/video/town.avi).

#### Characters and plants

The main difficulty was again the smoothness of the picture. Tests were carried out on different levels of detail. The results showed that the quality fluctuates significantly depending on the contents of the scene (plants, people or buildings). The solution considered was to fragment into different implementations depending on the type of data. The Multi Resolution Mesh techniques chosen at the end of the research constitute a considerable advance compared to the state of the art in this field.

Another difficulty concerned the scalability of the characters (research and development of solutions to change the coloring and composition of the character meshes).

Finally, research was undertaken to give the impression that the plants sway in the wind.

#### Particle system

It was necessary to develop a very powerful and comprehensive particle system to be able to create the 1000s of effects necessary to add life and movement to the universe. The system, like the other 3d systems, is totally dynamic. The number of particles generated depends on the capacity of the machine, the complexity of the scene, the number of particle systems, etc. (See appendix/doc/3d/training_particle_system.doc and the video appendix/video/realtime.avi).

#### Audio environment

Advances in PC performance and audio hardware are opening up new horizons for audio immersion. Working with experts in film sound effects, the team's goal was to design and develop a system for representing audio environments and creating and managing sound for a PC application. Notable changes were made to the sound mixing (as in movies, the objective is to accentuate the sound impressions and not to render reality). This also includes the management of the differences between day and night, weather conditions, seasons, etc... (See documents in appendix/doc/sound)

#### Collision detection and path finding

The completely new representation of the landscape posed a problem related to path finding and collision detection.

Collision detection tests must be performed in less than 10 nanoseconds per moving object (too fast to allow disk access). 

The path finding algorithm must be performed in less than 1 millisecond. A compact polygon representation would require about 100 GB (too large to fit on the server memory). The Bezier patch representation is too slow for a real time analysis.

An original iso-surface representation has been invented to get around this obstacle (see document annex/doc/3d/training_path_finding.doc and annex/doc/3d/collision_data.doc).

## Progress made — Results obtained — Originality of the solution chosen

### 3D

The rendering system for the terrain (see the annex/video/desert.avi) and the characters works (see the annex/exe/MRM executable).

### Network

Inter-server communication system in 5 layers (see document annex/doc/net/new_layer1_graph.doc and annex/doc/net/nelnet_uml.png and annex/doc/net/nel_net.doc).

Priority-based distribution of data.
Patch system for clients and servers that takes the best of the 2 existing methods.

Implementation of a UDP network protocol with error recovery according to the importance of the lost data (see document annex/doc/net/frontend.doc).

### Artificial Intelligence

The agents are working.

### What to do next

- Optimization
- Stability
- Full-scale test

# Bibliography

## Network

- \[Singhal/Zyda\] Singhal, S., Zyda, M. "Networked Virtual Environments". Addison-Wesley, 1999
- \[GDC2000\] Bernier, Y. "Half-Life and TeamFortress Networking: Closing the loop on Scalable Network Gaming Backend Services".
- \[GDC2001B\] Bernier, Y. "Latency Compensating Methods in Client/Server In-game Protocol Desgin and Optimization".
- \[GDC2001T\] Terrano, M. Bettner, P. "1,500 Archers on a 28.8: Network Programming in Age of Empires and Beyond"
- \[Tridgell\] Tridgell, A. "Efficient Algorithms for Sorting and Synchronization. http://samba.org/~tridge/phd_thesis.pdf
- \[Kansal\] Kansal, A. Karandikar, A. "Jitter-free Audio Playout over Best Effort Packet Networks". ATM Forum International Symposium

## Artificial Intelligence

- \[Rhodes\] Rhodes, B. "PHISH-Nets: Planning Heuristically in Situated Hybrid Networks". MIT Media Arts and Sciences S.M. Thesis. http://rhodes.www.media.mit.edu/people/rhodes/Papers/PHISH-Nets/
- \[Bryzon\] Bryson, J. Flack, J. "Emotion and Action Selection in an Artificial Life Model of Social Behavior in Non-Human Primates". http://www.ai.mit.edu/~joanna/publications.html
- \[Sanza\] Sanza, C. "Evolution d’entités virtuelles coopératives par système de classifieurs". Thèse de Doctorat présentée à l’université Paul Sabatier de Toulouse. http://sr71bb.multimania.com/Publis.html
- \[Burke\] Burke, R. Isla, D. Downie, M. Ivanov, Y. Blumberg, B. "Creature Smarts : The Art and Architecture of a Virtual Brain". GDC 2001, page 147. http://characters.www.media.mit.edu/groups/characters/
- \[Reynolds\] Reynolds, C. "Steering Behaviors For Autonomous Characters" GDC1999, Miller Freeman Game Group, San Francisco, California. http://www.red3d.com/cwr/steer/

## 3D

- \[Hoppe1\] Hoppe, H. "Progressive Meshes". http://research.microsoft.com/siggraph96/96/progmeshes.htm
- \[Hoppe2\] Hoppe, H. "Efficient Implementation of Progressive Meshes". Technical Report MSR-TR-98-02. January 1998
- \[Hoppe3\] Hoppe, H. "Smooth View-dependent Level-of-detail Control and its application to terrain rendering". http://davinci.informatik.uni-kl.de/vis98/archive/tp/papers/svdlod.pdf
- \[Duchaineau\] Duchaineau, M. Wolinsky, M. Sigeti, D. Miller, M. Aldrich, C. Mineev-Weinstein, M. "ROAMing Terrain: Real-time Optimally Adapting Meshes". October 19, 1997
- \[Dobashi\] Dobashi, Y. "A simple, Efficient Method for Realistic Animation of Clouds". Computer Graphics Procedings 2000
- \[Lee\] Lee, A. "Displaced Subdivision Surfaces" Compute Graphics Procedings 2000














