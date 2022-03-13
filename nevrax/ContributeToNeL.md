---
title: How to contribute to NeL
description: 
published: true
date: 2022-03-07T08:40:06.855Z
tags: 
editor: markdown
dateCreated: 2022-03-06T22:14:52.859Z
---

> Archived copy. Do not update.
{.is-danger}

You found a bug or ported NeL to a new OS and you want to share that with others but you don't know how to do that? Perfect, you are on the perfect page!  
  
First, you have to read the [CodingConventions](./codinghowto) and to be sure that you follow all rules.  
  
There's not public write access to the CVS, only Nevrax team is able to commit into the CVS. You have to create a patch:  
  
### If you use wincvs  
  
Click on the NeL directory and then select the menu "query-\>diff...". Tick the "Unified diff" checkbox and then the ok button. Now you just have to copy/paste the output in a notepad and save the text file.  
  
### If you use tortoise cvs  
  
Locate the file you have changed in the NeL source tree, right click this file and in the menu that appears navigate to the **CVS** then **Make Patch** option and left click, a window will appear and the file will be compared automatically to the online version.  
  
After a few moments a dialog box will appear asking for the name you wish to save the patch file as, this should automatically call the patch file the same name as the source file with a .patch extension opposed to .h or .cpp.  
  
### If you use command line cvs  
  
In the directory code\\nel, execute in a command line window:  

```
cvs -z3 -q diff -u >mypatch.patch
```
  
Now you can send the .patch file(s) to nevrax, contact details can be found on this site.