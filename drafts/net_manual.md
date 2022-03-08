---
title: dsfd
description: 
published: true
date: 2022-03-08T08:25:19.242Z
tags: 
editor: markdown
dateCreated: 2022-03-08T03:48:48.365Z
---

## Common Functionality

### Sending Emails



### NeL Network Services



#### Creating Services

Following the class definition and implementation of methods you will need to, in your source file, declare the class as a service using the NLNET\_SERVICE\_MAIN. This macro has seven (7) arguments:

1. Service Class Name: e.g. CMyService
2. Short Service Name: e.g. "MYS"
3. Long Service Name: e.g. "my\_service"
4. Service Running TCP Port: e.g. set to 0 for auto-assignment
5. Service Callback Array: e.g. CallbackArray
6. Service Default Config Directory: e.g. "/opt/nel/etc"
7. Service Default Log Directory: e.g. "/opt/nel/var/log"

The default config directory and default log directory can be an empty string ("") in which case the service will use the current working directory, or in otherwords it'll look for its configuration and write its logs to the directory that the service was run from. In the example above we used "EmptyCallbackArray" for the service callback array. This is a delivered callback variable that has no callbacks listed for the service. Callbacks will discussed in a later section. The long service name is important because the service will search the default configuration directory for this name plus _.cfg_ for its configuration. The short service name is how you will refer to **all running instances** of this service. Finally the service class name is the class you defined earlier. The only method that requires implementation is the _init()_ method, however it need not require any logic. Here is a brief example in code:

```c++
NLNET_SERVICE_MAIN(CMyService, "MYS", "my_service", 0, CallbackArray, "", "")
```

 This layer, which will be discussed

