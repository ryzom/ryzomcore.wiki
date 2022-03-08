---
title: dsfd
description: 
published: true
date: 2022-03-08T07:28:25.806Z
tags: 
editor: markdown
dateCreated: 2022-03-08T03:48:48.365Z
---

## Common Functionality

ddd

### Sending Emails

One of the common utilities that NeL provides is a very simple email (SMTP) interface for sending information emails. This could be useful for situations like crash reports. This system has two functions involved in its use:

```c++
void setDefaultEmailParams (const std::string &smtpServer, const std::string &from, const std::string &to);

bool sendEmail(	const std::string &smtpServer,
		const std::string &from,
		const std::string &to,
		const std::string &subject,
		const std::string &body,
		const std::string &attachedFile,
		bool onlyCheck);
```

The _setDefaultEmailParams_ sets default values for the SMTP server to use, the _From_ email address and the _To_ email address. You can call this method to set those for all subsequent calls to _sendEmail_ - this allows you to send empty strings to this function thus using the default.

Do not use the _setDefaultEmailParams_ function from within a NLNET service since the service already accomodates this through config file variables. If you wish to use _sendEmail_ from within a service you need to change the following config file variables in the service config file:

* DefaultEmailSMTP
* DefaultEmailFrom
* DefaultEmailTo

Actually sending emails through this function is very easy. Note that if you configured the defaults using a config file (for services) or through a call to _setDefaultEmailParams""_ you can use empty strings (e.g. "") for the first three parameters: server, from and to. The next two arguments, subject and body, are required and should reflect the subject and body of the email you would like to send. The final two arguments, _attachedFile_ and _onlyCheck_, are optional. The _onlyCheck_ flag is _false_ by default. It tells the email functionality to mock sending the email but not actual complete the transmission and is useful for testing but not likely to be used in production code.

The _attachedFile_ argument is also option by should contain the path and filename of the file you want to send. The email functionality will look up the file, determine the mime-type based on a limited hard coded list and then uuencode it so that it appears as a standard attachment in standards-complant mail clients.

```c++
// Send an email using the defaults defined by the service (config file) or by a previous call to setDefaultEmailParams().
sendEmail("", "", "", "Test email.", "This is just a test, probably something important.");
```

### Message Management



### NeL Network Services

The heart and power of the NeL network module is layer five, Unified Networking. This is the delivered framework providing functionality for server-to-server communication as well as the necessary functionality to participate in a NeL Network Services (or NeLNS) shard. The NeLNS services will be discussed in detail in future chapters but the one service that will is critically important to this chapter is the Naming Service, or NS. The Naming Service provides a universal lookup system for the unified network classes, it allows you as a service developer to programmatically find other services within your shard by name.

#### Creating Services

The first step in working with NeLNS is understanding that NeLNS provides the essential framework for a server but provides no game functionality. For example the Snowballs technology demo requires three services in addition to NeLNS: a frontend service (FES), a position service (POS) and a chat service (CHAT). The FES is the most common service - every shard will need an implementation of at least one FES, but the other two services implement game logic.

To create a service you will first need to define your service class. This class must inherit the _NLNET::IService_ class - this is the basis for all NLNET services. Following the class definition and implementation of methods you will need to, in your source file, declare the class as a service using the NLNET\_SERVICE\_MAIN. This macro has seven (7) arguments:

1. Service Class Name: e.g. CTestService
2. Short Service Name: e.g. "TS"
3. Long Service Name: e.g. "test\_service"
4. Service Running TCP Port: e.g. 37000
5. Service Callback Array: e.g. EmptyCallbackArray
6. Service Default Config Directory: e.g. "/opt/nel/etc"
7. Service Default Log Directory: e.g. "/opt/nel/var/log"

The default config directory and default log directory can be an empty string ("") in which case the service will use the current working directory, or in otherwords it'll look for its configuration and write its logs to the directory that the service was run from. In the example above we used "EmptyCallbackArray" for the service callback array. This is a delivered callback variable that has no callbacks listed for the service. Callbacks will discussed in a later section. The long service name is important because the service will search the default configuration directory for this name plus _.cfg_ for its configuration. The short service name is how you will refer to **all running instances** of this service. Finally the service class name is the class you defined earlier. The only method that requires implementation is the _init()_ method, however it need not require any logic. Here is a brief example in code:

```c++
class CTestService : public IService
{
public:

        /*
         * Initialization
         */
        void init() { }
};

NLNET_SERVICE_MAIN( CTestService, "TS", "test_service", 37000, EmptyCallbackArray, "", "" )
```

There are three methods that you may implement that the service system will call and what are some common uses:

|Service Method|Probable Uses|
|--- |--- |
|init|Initialize service callbacks, other callback services if communicating with non-services, loading data, etc.,|
|update|Called every loop. This is where you would start implementing your service logic.|
|release|Disconnecting any non-service callback servers, releasing memory, etc.|

This is enough to get your service running but isn't getting your service to do critically important tasks like receive messages from other services. To accomplish this we will need to learn about callback and setting up callback arrays.

The notion of callbacks starts in an earlier layer of the NeL network module: layer 3, the message management layer. This layer, which will be discussed

#### Working With Unified Networking

ddd

#### Commands and Variables in Services

ddd

### Creating Network Modules

ddd