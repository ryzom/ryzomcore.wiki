---
title: NeL Misc
description: 
published: true
date: 2019-11-26T05:58:17.016Z
tags: 
---

# Basics

## Handling Command Line Options

(TBD, code needs to be finished)

## Using Logging

The debugging system allows to log information at various levels. To get started you will want to include the header file "nel/misc/debug.h". This header contains all of the macros necessary to begin logging. The logging facilities provide five different logging levels: Error, Warning, Info, Debug and Assert. Each logging level can be accessed using it's associated logging macro. Each of these will take an expression (denoted by exp in the table below) and this expression is typically in the format that is passed to function *printf.*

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

As you can see above these methods allow you to display strings variable arguments such as if you were using the printf function. In the default behavior, the text passed to these macros is displayed into STDOUT except in RELEASE mode. The text logged is also written into a file called "log.log" in the working directory. These macros print the strings with an information header.

Example:

```c++
sint32 age = -2;
nldebug( "Toto is %d years old", age );
if ( age < 0 )
{
	nlerror( "Invalid age for toto : %d", age );

	// the program will not come here because nlerror throws an exception to exit
}
```
```
STDOUT (logger thread_id file line: debug_string):
DBG 1234 myfile.cpp 10: Toto is -2 years old
ERR 1234 myfile.cpp 13: Invalid age for toto : -2
Abort

FILE OUTPUT (date time logger debug_string):
01/04/11 18:24:50 DBG: Toto is -2 years old
01/04/11 18:24:50 ERR: Invalid age for toto : -2
```

Because NeL allows you to create multi-threaded programs these macros use mutual exclusions (mutex) to ensure no data is corrupted and the displayed text not interlaced. You will become very familiar with using the nlinfo macro as it is the most commonly used macro.

## Using Config Files

Config files in NeL provide you with a powerful way to set up your programs at runtime. There are two parts to working with config files: the config file format and the CConfigFile class. There is a fantastic sample for this, so feel free to look in the samples directory for more hands on information. NeL makes working with config files a breeze so we'll cover the code portion first.

### The Config File Code

#### Retrieving Config File Values

Most of the work done on a config file will be done through the CConfigFile class.

```c++
CConfigFile cf;
cf.load("myconfig.cfg");
int var1 = cf.getVar("var1").asInt();
```

Retrieving variables from the config file is almost that simple. The config file system allows you to convert config file values to a variety of types:

|Type|Conversion Method|
|--- |--- |
|int|asInt()|
|double|asDouble()|
|float|asFloat()|
|string|asString()|
|bool|asBool()|

#### Working With Config File Arrays

This covers the essentials of working with config files but there's a whole lot more to config files. You can work with arrays in config files as well. When a parameter in the config file is declared as an array you can access it using the size method and then the asInt(int) method. You're not locked in to asInt, though, you can use all of the type conversion methods - the int parameter is what is important. Here is an example of accessing an array from the config file:

```c++
for (int i = 0; i < cf.getVar("myArray").size(); ++i)
{
	nlinfo("this is member %d of the array: %s", i, cf.getVar("myArray").asString(i).c_str());
}
```

You can see above that I was able to get the "myArray" variable and convert a specific member of it to the string type.

Something that is important to note: if you try to get a variable that doesn't exist or convert it to a type that NeL cannot convert it to (such as trying to convert a string to an integer) the config file system will throw the exception EConfigFile. If you are loading config files that may be changed or accessing variables that may not be in the config file it is highly recommended that you place you getVar calls within a try/catch block to compensate for potential config file errors.

#### Setting Config File Variables

The config file system allows you to update existing config files. The benefit to this is that you can update or fix config files from within your code automatically. There is only one downside to writing a config file from code: any formatting that you have in the config file and any comments you have are completely lost. With that said, here is a quick example of how you can set a config file variable and save it:

```c++
// Set a variable with an integer value.
cf.getVar("myVariable").setAsInt(65536);

// Create an array or strings.
std::vector<std::string> foo;
foo.push_back("test");
foo.push_back("bar");
cf.getVar("myArray").setAsString(foo);

// Call this method to save the config file:
cf.save();
```

#### Config File Callbacks

One last thing that config files allow you to do is monitor whether a file or variable has changed. This is useful if you want to drive runtime activity from the file or automatically adopt changes from the config file. The config file system provides two ways of monitoring changes to the config file system - by config file or by config file variable. To implement these you will need to create a function that can be called by the config file system in the event of a change.

_By Config File_

```c++
void myCallbackName()
```

_By Config File Variable_

```c++
void myVariableCallbackName(CConfigFile::CVar &var)
```

Once you have defined the methods you are interested in you simply need to register the callback with the config file system:

```c++
// For config file wide changes
cf.setCallback(myCallbackName);
// For config file variable specific changes
cf.setCallback("myVariable", myVariableCallbackName);
```

#### Miscellaneous Config File Options

The config file class also has a few options to help you out. One of the handiest ones is the `UnknownVariables` public member. This vector of strings lists all of the variables that were requested but not found in the config file. You can use this method during troubleshooting to see if you have a misconfigured config file or to see what variables your code is calling that are not found. This can be extremely handy for finding typos within your code.

Also handy for troubleshooting is the `display()` public method. Call this method to make the config file system print out all of the variables that it loaded to to the InfoLog.

### The Config File Format

The config file format uses C++ style comments:

```c
// This is a comment in the config file.

/*
 * And so is this!
 */
```

Really the format for a config file is pretty straight forward. Here is a good example:

```c
var1 = 123;               // var1 type:int,    value:123
var2 = "456.25";          // var2 type:string, value:"456.25"
var3 = 123.123;           // var3 type:real,   value:123.123

// the resulting type is type of the first left value
var4 = 123.123 + 2;       // var4 type:real,   value:125.123
var5 = 123 + 2.1;         // var5 type:int,    value:125

var6 = (-112+1) * 3 - 14; // var6 type:int, value:-347

var7 = var1 + 1;          // var7 type:int, value:124

var8 = var2 + 10;         // var8 type:string, value:456.2510 (convert 10 into a string and concat it)
var9 = 10.15 + var2;      // var9 type:real, value:466.40 (convert var2 into a real and add it)

var10 = { 10.0, 51.1 };   // var10 type:realarray, values:{10.0,51.1}
var11 = { "str1", "str2", "str3" }; // var11 type:stringarray, values:{"str1", "str2", "str3"}

var12 = { 133, -1 };      // var12 type:intarray, values:{133,-1}

var13 = { 1, 0.5, -1 };
```

## Basic Debugging

In addition to the logging facilities NeL provides some basic debugging tools and the basis of some exception handling. There are two main debugging macros and one exception that are useful in every day development: nlstop, nlerror() and the EFatalError exception. You can also find an informative sample called debug in the NeL source tree that covers this subject as well as some basic logging.

The nlstop macro is the most basic of the two. It requires no parameters and simply stops the code at that point. The nlstop macro perform no login in non-Debug build modes but it is important to be familiar with it and use it when building in Debug modes such as Debug or ReleaseDebug. In the Microsoft IDEs the macro will opt to set a breakpoint in the code and exit you if you are running within the IDE. This is a great way to programmatically set breakpoints for failure code rather than a simple error. The nlstop macro does throw the EFatalException exception, but unlike nlerror() (which will be covered next) it does not allow you to provide any contextual information.

The nlerror() macro is a useful variation in that you can use it immediately halt execution of the program but still provide useful, context sensitive logging. Because nlerror() calls abort() it should be used sparingly and only in situations where continued execution of code could cause problems, predictable crashes and other things of that nature. An important feature of nlerror() is that it emits an EFatalException exception that you can catch. This is tremendously useful for any cleanup that may be necessary upon a fatal error. Here's an example:

```c++
// when the program failed, call nlerror(), it displays the message and throws a EFatalError to
// exit the program. don't forget to put a try/catch block everywhere an nlerror could
// occurs. (In Visual Studio press F5 to continue)
try
{
	nlerror("nlerror() %d", 4);
}
catch(EFatalError &)
{
	// just continue...
	nlinfo("nlerror() generated an EFatalError exception, clean up and continue.");
}
```

## String Utilities

The NeL framework provides a wealth of string utilities for string manipulation and conversion. Four of the most important features are the toString and fromString methods as well as the CSString and ucstring classes. There are also many useful utility functions that we will also cover.

### String Conversion

The string conversion utility really comes down to two components in NeL: a series of overloaded functions called toString() and fromString(). The names of these functions is pretty self-explanatory - the toString() functions convert a parameter to a string value and the fromString() functions convert a string to their native value. Listing all of the available overloads would take too much space but here is a quick demonstration using the nlinfo() logging facility.

```c++
void stringConversion()
{
	// Used to demonstrate integer conversion.

	int myInt = 10;
	std::string myStrInt = "15";

	// Convert the integer to a string and log it.

 	nlinfo("myInt's current value is: %s", NLMISC::toString(myInt).c_str());
	// The above will log: myInt's current value is: 10

	// Now convert the string into the integer and then log it again.
	myInt = NLMISC::fromString(myStrInt);
	nlinfo("myInt's new value is: %s", NLMISC::toString(myInt).c_str());
	// The above will log: myInt's new value is: 15
 
}
```

You can see how simple it was to convert a primitive into a string for logging or debugging. But you could also use these facilities in other practical applications - especially the fromString() functions. You could use this to parse user input into native primitive members or variables for use in game logic, for example.

### The CSString Class

The CSString class is a very useful string utility class. It provides a wealth of utility functions too numerous to name all here and explain each of there uses. It would be better to quickly peruse the API documentation to see all of the methods available. A quick summary however is appropriate. You can create a new version using several versions of the constructor which access C-style char strings, C++ strings and a couple variations of formatted strings.

Once you have a CSString object created you can use it as you would any C++ style string however with the added benefit of several utility methods that allow you to split the string several ways, crop the string, manipulate case and several ways to do case-insensitive searches and compares.

### The ucstring Class

The ucstring class is a variation of the standard C++ string class developed within NeL to support unicode strings. For this reason you will not find the ucstring class in any of the NeL namespaces. Not much explanation it necessary for this since if you know how to use std::string you will know how to use ucstring. There are three important additional methods provided on this class which merit explanation: toString(), fromUtf8() and toUtf8().

There are two variations of the toString() method: one which returns a std::string value and one which takes a std::string argument. The former you would use to convert a ucstring into a std::string for portions of your code which are not unicode-aware. The latter you would use if you need to convert a standard string into a unicode string for portions of code which are strictly unicode.

The fromUtf8() and toUtf8() are used for conversion between UTF8 and UCS2 strings.

### Utility Functions and Classes

For people not using the CSString class there are also a number of functions in the NLMISC namespace for string manipulation. Below is a table of interesting functions for std::string and ucstring users.

`bool testWildCard (const char *strIn, const char *wildCard)`
Checks strIn using wildCard - a wild-card string. Case-sensitive.
```c++
testWildCard("hello world", "hello*");
```

`void splitString(const std::string &str, const std::string &separator, std::vector< std::string> &retList)`
Splits str into a vector (retList) of strings using a separator. Also splitUCString() accepts ucstring instead of std::string. Case-sensitive.
```c++
std::vector<std::string> foo;
splitString("a:b:c", ":", &foo);
```

`bool strFindReplace(T &str, const T &strFind, const U &strReplace)`
        For both std::string and ucstring find a sub-string strFind in str and replace instances of it with strReplace. Case-sensitive.
```c++
strFindReplace("badString", "bad", "good");
```

`std::string toUpper (const std::string &str)`
Also toLower(), same syntax. Converts the entire case of str.
```c++
std::string foo = toUpper("foBaR");
```

`std::string stringFromVector (const std::vector< uint8 > &v, bool limited=true)`
        Converts a vector of bytes into a readable string. Unprintable characters are replaced with '?'.
```c++
std::vector<uint8> bar;
// Hi
bar.add(72); bar.add(105);
std::string foo = stringFromVector(&bar);
// foo == "Hi"
```

`std::string bytesToHumanReadable (const std::string &bytes)`
Converts a string representing bytes into a human readable string.
```c++
std::string foo = bytesToHumanReadable("105123"); // foo is now "102kb"
```

`std::string bytesToHumanReadable (uint32 bytes)`
Converts an integer into a human readable string representing bytes.
```c++
std::string foo = bytesToHumanReadable(105123); // foo is now "102kb"
```

`uint32 humanReadableToBytes (const std::string &str)`
Converts a string with a human readable byte representation into the byte amount.
```c++
uint32 bytes = humanReadableToBytes("102kb"); // bytes is now 105123
```

`std::string secondsToHumanReadable (uint32 time)`
Converts a number of seconds into a human readable string.
```c++
std::string readableTime = secondsToHumanReadable(3600); //readableTime is now "1h"
```

`uint32 fromHumanReadable (const std::string &str)`
Converts a human readable time or bytes into a number of seconds.
```c++
int bytes = fromHumanReadable("102kb"); // bytes is now 105123
int seconds = fromHumanReadable("1h"); // seconds is now 3600
```

`void explode (const std::string &src, const std::string &sep, std::vector< std::string > &res, bool skipEmpty=false)`
Splits a string src by a separator sep into a vector res. The skipEmpty parameter informs explode to not replace the vector if there are no matches.
```c++
const std::string myString = "a:b:c:d";
const std::string mySep = ":";
std::vector<std::string> myVec;
explode(myString, mySep, &myVec);
```

## Internationalization

There are three tools you can use in implementing internationalization in NeL-based applications. There's the CI18N class, the STRING_MANAGER and finally unicode string class ucstring which was covered in an earlier section. The ucstring class is useful for providing unicode strings but in and of itself performs no internationalization.

### The CI18N Class

The CI18N class is probably the most useful internationalization tool provided by NeL. A quick introduction to this in the form of code will illustrate how easy it is to use this tool:

#### Internationalization Sample

_fr.uxt_

```
// This is the name of the language.
LanguageName    [Français]
Hi                              [Bonjour]
PresentI18N             [%s est fière de vous présenter le système d'internationalisation de NeL]
ExitStr                 [Appuyez sur <entrée> pour quitter]
```

_en.uxt_

```
// This is the name of this language.
LanguageName    [English]
Hi                              [Hello]
PresentI18N             [%s is proud to present you NeL Internationalisation system]
ExitStr                 [Press <return> to exit]
```

_sample.cpp_

```
int main (int argc, char **argv)
{
	createDebug();
	InfoLog->displayRawNL("Please, choose 'en', 'fr' or 'de' and press <return>");

	std::string langName;
	std::getline(std::cin, langName);

	// load the language
	CI18N::load(langName);

	InfoLog->displayRawNL(CI18N::get("Hi").toString().c_str());
	InfoLog->displayRawNL(CI18N::get("PresentI18N").toString().c_str(), "Nevrax");
	InfoLog->displayRawNL(CI18N::get("ExitStr").toString().c_str());
	getchar();

	return EXIT_SUCCESS;
}
```

As you can see above you only need to create a key-value pair for a string ID (in the example this is referenced in the get() method) and the internationalized string.

#### Internationalization File Format

The file format for the NeL internationalization system is pretty simple but is very powerful. It allows you to comment your files as well as providing you a powerful preprocessing system. These files should always be named languagecode.uxt where valid language codes are flexible but good examples are en, fr, and de as seen in the sample above.

Labels and and label texts are the core component and most important part of the file format. As soon in the above example and following examples a label is the first set of alphanumeric characters on the line. The label text is indicated by enclosing it following label with the [ and ] characters. Label text can have newlines in them, allowing the response to be several lines long. You can also indicate the use of things or explain the purpose behind the file using comments. Comments come in the form of simple C-style comments.

In addition to a useful comment system the file format also has a system of preprocessor definitions. These allow you some limited programmatic flexibility (through defines and if-statements) as well as tremendously useful include system. It is important to note that the if-statements adhere to scope and therefore can be nested. Listed below are the available preprocessor definitions. The preprocessor if-statements have increased importance when using the #optional statement as well as the load proxy (discussed in the section about the CI18N class) as these inject some dynamics into the loading of your internationalization strings.

The system disables preprocessing by default - you will need to implement an CI18N::ILoadProxy class and use the setLoadProxy() method so that you can calls readTextFile() with your own arguments. See the discussion below about load proxies.

|Preprocessor Command|Description and Use|
|--- |--- |
|#include filename|Includes the file specified into the internationalization file at the point this command is specified.|
|#optional filename|Includes the filed specified into the internationalization file at the point this command is specified, however the file inclusion is optional and does not error if the file is not found.|
|#define value|Inserts value into a list of predefined values.|
|#ifdef value|If value is defined (see #define) then start a new scope, otherwise bypass loading labels between this statement and the corresponding #endif.|
|#ifndef value|If value is defined (see #define) then start a new scope, otherwise bypass loading labels between this statement and the corresponding #endif.|
|#endif|Ends an if-statement scope.|

#### Using the CI18N Class


