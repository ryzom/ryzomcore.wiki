---
title: NeL Misc
description: 
published: true
date: 2019-11-26T05:42:01.653Z
tags: 
---

# Basics

## Handling Command Line Options

(TBD, code needs to be finished)

## Using Logging

The debugging system allows to log information at various levels. To get
started you will want to include the header file "nel/misc/debug.h".
This header contains all of the macros necessary to begin logging. The
logging facilities provide five different logging levels: Error,
Warning, Info, Debug and Assert. Each logging level can be accessed
using it's associated logging macro. Each of these will take an
expression (denoted by exp in the table below) and this expression is
typically in the format that is passed to function *printf.*

|Logging Method|Log Level|Description|
|--- |--- |--- |
|nlerror(exp)|Error|This method always logs to ErrorLog. Once completed logging it will throw the EFatalError exception. This must be in a try/catch block.|
|nlerrornoex(exp)|Error|This method always logs to ErrorLog. Unlike nlerror, this method does not throw an exception. It simply exits the application. This is typically used in a catch block.|
|nlwarning(exp)|Warning|In RELEASE mode this method does nothing. In all other modes this method logs to the WarningLog. The parameter exp is in printf syntax.|
|nlinfo(exp)|Info|In RELEASE mode this method does nothing. In all other modes this method logs to the InfoLog. The parameter exp is in printf syntax.|
|nldebug(exp)|Debug|In RELEASE mode this method does nothing. In all other modes this method logs to the DebugLog. The parameter exp is in printf syntax.|
|nlassert(exp)|Assert|In RELEASE mode this does nothing.  In all other modes if the expression is false, it will log and then abort().|
|nlassertonce(exp)|Assert|In RELEASE mode this does nothing.  In all other modes if the expression is false, it will log and then abort(). This will only execute once in a loop.|
|nlassertex(exp,str)|Assert|In RELEASE mode this does nothing.  In all other modes if the expression is false, it will log the parameter str and then abort().|
|nlverify(exp)|Assert|In RELEASE mode this executes exp and nothing more. Otherwise this is the same as nlassert.|
|nlverifyonce(exp)|Assert|In RELEASE mode this executes exp and nothing more. Otherwise this is the same as nlassertonce.|
|nlverifyex(exp,str)|Assert|In RELEASE mode this executes exp and nothing more. Otherwise this is the same as nlassertex.|

