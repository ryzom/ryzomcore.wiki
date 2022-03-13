---
title: Manual for Nevrax Macros
description: 
published: false
date: 2022-03-08T20:35:34.066Z
tags: 
editor: markdown
dateCreated: 2022-03-06T02:57:38.309Z
---

# New features of 22/05/2001

- NevraxNewClass: To make the directory of the include files the same as the include files to be the męme as the source files, specify an empty string for the directory of the include (dialog box #4)

- There is now a file nevrax_macros_ryzom.dsm. The only difference with nevrax_macros.dsm is that the name of the project generated in the header of the files is not NEL but RYZOM.

- (Windows 2000 only) The macro NevraxToggleHCPP now searches for the .h file in the three directories if the .cpp file is part of NeL :
  - R:\code\nel\include\nel<module>
  - R:\code\include_private\nel<module>
  - The directory of the .cpp file
The search for the .cpp file corresponding to a .h belonging to NeL is done in :
  - R:\code\nel\src\<module>
  - The directory of the .h file

If the file is not part of nel, the search is only only in the same directory as the starting file. starting file.

# New from 14/12/2000
  
- The NevraxNewClass macro stores the source and include directories in the configuration file R:\code\tool\VisualStudioMacros\nevrax_new_class.cfg (unless you use nevrax_macros_98.dsm).
IMPORTANT: Before running the macro, you must add the default directories (for example R:\code\nel\src and R:\code\nel\include\nel) in the config file, manually.

# What's new since 18/09/2000

- The NevraxNewClass macro stores your name in a file (R:\code\tool\VisualStudioMacros\nevrax_new_class.cfg) (unless you use nevrax_macros_98.dsm).
- When you specify a working directory (e.g. misc, net), the macro defines the corresponding namespace, starting with with RKn in the .h and .cpp files.
- When you specify a working directory (e.g. misc, net), the .h and .cpp files are added to the same name if it is not the active project.


# Note of 13/09/2000

In this document, replace nevrax_macros.dsm with nevrax_macros_98.dsm if the NevraxNewClass macro of nevrax_macros.dsm generates an error when instantiating an ActiveX Automation object "FileSystemObject".
This problem was found under Windows 98, not under under Windows 2000.
In version 98, there is no existence test for files and directories, and your files and directories, and your name is not stored in a file. stored in a file.


# What's new since 07/09/2000

- The NevraxNewClass macro asks you and memorizes your name, to insert it in the \name field of Doxygen.
- The NevraxNewClass macro tests the existence of directories and files: it checks that the .h and .cpp files do not exist that the directories of the include and source files exist, and informs you directories exist, and informs you when the .h file of the possible file does not exist.


# Installation

- In Visual Studio, menu Tools, Macros, Options>>, Loaded Files, Browse, R:\code\tool\VisualStudioMacros\nevrax_macros.dsm, Close

- (Optional) Keyboard shortcut: Tools menu, Macros, choose nevrax_macros in the Macro File list, select NevraxToggleHCPP, Options>>, Keystrokes, in "Press new shortcut key" type the combination Ctrl+\< (Ctrl key and \< key). In "Current keys" you can see
Ctrl+\< is displayed; Close

- (Optional) Additional button: Tools menu, Macros, select NevraxNewClass (from file nevrax_macros), Options\>\>, toolbars, drag and drop NevraxNewClass on a toolbar of Visual Studio, choose an image for the button (for example the little yellow pencil), OK pencil), OK, Close.


# Use

- NevraxToggleHCPP (keyboard shortcut "Ctrl-\<" installed in 1.b. above) This macro is used to ŕ switch from an .h ŕ to a .cpp and vice versa.
  It is compatible with the NeL tree structure.

- NevraxNewClass (button installed in 1.c. above)
  This macro is a class creation wizard, adapted for NeL. It must ę be used when a C++ project is open.
  Steps:
  1. Choice of the name of the class. Ex: CMaClass
  2. Confirm the name of the .h and .cpp files ŕ create. Ex: For CMaClass, the macro proposes my_class.
  3. Confirmation of the .cpp source directory. By default :
     R:\code\nel\src
     For the current directory of the project, enter a dot (.)
  4. Confirmation of the directory of includes .h. Default:
     R:\code\nel\include\nel
     For the current directory of the project, enter a dot (.)
  5. Choice or confirmation of the working directory. This one must be typed once per session of Visual Studio, after which it is memorized. Exs: misc or system or 3d or ia or network or database
     The directories thus formed (ex: R:\code\nel\s and R:\code\nel\include\nel\misc) must already exist, otherwise without which Visual Studio will trigger an "unknown error" when saving the file.
     For the current directory of the project, enter nothing.
  6. Choice or confirmation of the programmer's name. As in the previous step previous step, it is typed only once per session of Visual Studio session.
  7. Choice of a base class (if the new class must be derived from a parent class) derived from a parent class) (ex: CBaseClass) or NO BASE CLASS.
  8. If you have entered a base class, you must enter the name of the name of the include file of this class. Ex: nel/misc/base_class
     Don't forget the path (as in the example above).
  Note :
  The Cancel button works only in steps 1,2,6,7,8 (thanks VBScript!). If you make a mistake in 3,4 or 5, click on Cancel in step 6.
