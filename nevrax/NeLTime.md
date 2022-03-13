---
title: Time system
description: 
published: true
date: 2022-03-07T08:40:41.688Z
tags: 
editor: markdown
dateCreated: 2022-03-07T08:32:10.940Z
---

> Archived copy. Do not update.
{.is-danger}

# Introduction  
This page will describe all classes related to the time on NeL. All these classes are in the NeLMisc library.  
  

# CTime in time\_nl.h  
CTime contains only static methods to get the time, in second since Unix epoch, in millisecond or using processor ticks. Check time\_nl.h or Doxygen for more information.  
  

# CCPUTimeStat in cpu\_time\_stat.h  
Only works on Unices. Allows accurate timing measures for both cpu and process (at least at OS timing accuracy). Check cpu\_time\_stat.h or Doxygen for more information.  
  

# CStopWatch in stop\_watch.h  
Stopwatch class used for performance measurements and statistics. It allows you to measure the time elapsed with controls like _start_, _stop_, _pause_, and _resume_.  
Check stop\_watch.h or Doxygen for more information.  
  

* Simple Stop Watch usage is straight forward:

```c++
void foo()
{
        // create the stop watch.
        NLMISC::CStopWatch stopWatch;
        // start the timer.
        stopWatch.start();
        // ... process some code here.
        // stop the timer.
        stopWatch.stop();
        // and output the results.
        nlinfo("Time Elapsed in Milliseconds: %d", stopWatch.getDuration());
}
```
  
  
* Some slightly more advanced options are:

```c++
void foo()
{
        // create the stop watch.
        NLMISC::CStopWatch stopWatch;

        // start the timer.
        stopWatch.start();

        // ... process some code here.

        // pause the timer..
        stopWatch.pause();

        // ... process some code that shouldn't affect your dynamically.
        // add the time we want to assume the above code took.
        stopWatch.addTime( /* time here is in ticks... */ 1500 );

        // resume the timer.
        stopWatch.resume();

        // ... process some code here.

        // stop the timer.
        stopWatch.stop();

        // start the timer.
        stopWatch.start();
        // ... process the same code here.
        // stop the timer.
        stopWatch.stop();

        // and output the results.
        nlinfo("Time Elapsed in Milliseconds: %d", stopWatch.getDuration());
        nlinfo("Average Time of Both start/stop calls in Milliseconds: %d", stopWatch.getAverageDuration());
}
```
  
# CHTimer in hierarchical\_timer.h  
Allows to accurately measure performance of routines, and displays results hierarchically. It's the best way to know what is slow in your program. It's really easy to use and give you good measures.  
  

* Create a function to activate/desactive the bench.  

```c++
void switchBench()
{
        static bool benching = false;
        benching = !benching;
        if(benching)
        {
                nlinfo("Start of benchmark");
                CHTimer::startBench();
        }
        else
        {
                nlinfo("End of benchmark");
                CHTimer::endBench();
                CHTimer::display(InfoLog, CHTimer::TotalTime, true, true);
                CHTimer::displayHierarchicalByExecutionPathSorted(InfoLog, CHTimer::TotalTime, true, 64, 3);
        }               
}
```
  
* Then add H\_BEFORE and H\_AFTER around each code block you want to bench.  

```c++
H_BEFORE( nameofbenchinlist );
// ... your code to bench ...
H_AFTER( nameofbenchinlist );
```
  
* If you use H\_AUTO, it'll bench the current scope.  

```c++
void func()
{
  H_AUTO( func ); // it'll bench the func() scope
  // ...some code...
  if(i<j)
  {
    H_AUTO( func_less ); // it'll bench the if() scope
    // ...some code...
  }
  // ...some code...
}
```
