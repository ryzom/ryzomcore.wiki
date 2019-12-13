---
title: Switchboard Proposal
description: 
published: true
date: 2019-12-13T06:10:46.657Z
tags: 
---

#

Based on the shown need to include multiple services, dynamically instanced, within the same executable process; the demonstrated simplicity of the NeL Network Services' messaging and Naming Service mechanism; and the usability issues of the module system that was introduced alongside Ring; this document proposes a new networking protocol and complementary utilities to simplify the development and management of Ryzom services.

The current goal of this new protocol is to...
* multiplex multiple services, or interfaces, over each single connection,
* simplify the discovery of network services accross shard boundaries,
* add a security handshake, 
* be more friendly towards modern web programming languages,
* remain a low overhead protocol,
* be implementable on top of different transport protocols,
* and provide a compatiblity bridge utility service between old services.

# Background

In the current NeL network services, each server executable contains a single service with a set of message callbacks it will respond to. Each service connects with the Naming Service in order to discover other services. Messages are sent simply by naming the target service, and providing the message name. The system is inherently low-configuration, as theoretically only the NS needs to be provided for a service to join the cluster. Received messages are buffered and processed every 100ms in the game loop.

A module layer was built on top of this, using interfaces generated from XML files, which effectively pipes an entirely new mechanism on top of a single message callback, also bypassing the NS, and introducing it's own connection mechanisms. This system is not as straightforward, and is complicated by proxying through the older system, but shows the need for services to expose separable modules, or interfaces, rather than being single instanced. Additionally, allowing multiple services to be exposed over a single connection also allows transparent proxies to expose subsets of services to other remote connections.

# Developer Notes

Generally, each channel on the connection is assumed to be a single stream with TCP-like guarantees. Independent messages are sent sequentially over the same single channel. In some cases, in case the QUIC protocol would be used, individual messages could be given an out-of-order flag to specify that their message chain may be on a separate stream from the channel itself. When using WebSocket as the backing protocol, each message and channel is transmitted over a single WebSocket connection.

For reusing channel numbers, a good strategy is that when a channel number is generated that is already in use, to skip forward by a random value to skip possible blocks of used numbers. Need to make the channel number range configurable for testing purposes.

# Auth Utility Notes

The service connection is assumed to be unencrypted. For validating connection rights between services. The connecting service sends a random symmetric key, encrypted using the public key of the auth server. The connecting service also sends its connection passphrase, encrypted using the previously symmetric key. The auth service responds with a signed connection token that contains the connection rights of the service, encrypted with the symmetric key. The auth service does not assume that the connection is authenticated, the connecting server needs to use the decrypted token with other services. The signed token can be verified using the auth service public key.

The auth utility service will be advertised by the naming utility service to unauthenticated services. A service will reconnect to the NUS with the authentication when it has been granted.

# Naming Utility Notes

Upon disconnection from a naming service the existing cluster is retained, and upon reconnection the difference in reported state is pushed through. That is, when the naming service is disconnected no UP or DOWN messages will be received for services. A single ALL message is sent upon connection to sync the entire name set.

A service may programatically connect to multiple additional naming services, to allow connecting to remote namespaces. One namespace will be the default, and does not need a name, the others must be accessed by name.

Naming service assigns a numeric service ID for each service, and one for each host. The numeric ID is used as a single integer composed of two 16bit integers. A service ID by itself is unique, but the host ID is always included, to reduce the chance of re-use conflicts.

NUS, nel_naming_utility_service.exe

# Bridge Utility Notes

Effectively pretends to be the legacy NS for old services, proxies connections for new services. Possibly could also proxy the module stuff, but unlikely. Legacy services will see incoming messages as coming from BUS. Services may subscribe a message identifier prefix with BUS, that legacy services may use to send to new services through BUS. Or may be separate from legacy NS and actually set up a tcp listener for each service that wants to be advertised.

BUS, nel_bridge_utility_service.exe

# Combined Utility Notes

Executable that combines all utility services in one, simplifying debugging.

nel_utility_services.exe

# Developer Notes

* **IBlobStream**: General interface for any two-way messaging stream.
* **Multiplexer**: Implements the channel multiplexer. Multiplexes multiple IBlobStream over a single IBlobStream, two-ways.
* **Messaging**: Implements the message chain and callback handling.