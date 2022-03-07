---
title: Getting NeL sources
description: 
published: true
date: 2022-03-07T08:39:52.872Z
tags: 
editor: markdown
dateCreated: 2022-03-06T09:25:07.852Z
---

> Archived copy. Do not update.
{.is-danger}

# CVS Web

You can browse our CVS using [CVS Web](https://web.archive.org/web/20071028144642/http://cvs.nevrax.org/cgi-bin/viewcvs.cgi/) [(cache)](https://web.archive.org/web/20071028144642/http://www.nevrax.org/tikiwiki/tiki-view_cache.php?url=http%3A%2F%2Fcvs.nevrax.org%2Fcgi-bin%2Fviewcvs.cgi%2F).

You can also check CVS activity [here](https://web.archive.org/web/20071028144642/http://cia.navi.cx/stats/project/nel) [(cache)](https://web.archive.org/web/20071028144642/http://www.nevrax.org/tikiwiki/tiki-view_cache.php?url=http%3A%2F%2Fcia.navi.cx%2Fstats%2Fproject%2Fnel).

# Public CVS updates of the Nevrax internal CVS

Updates of the public Nevrax internal CVS occur at 02h00 am CET everyday.

# What is CVS

CVS stands for **Concurrent Version System**, a widely used system to store, archive, and manage large source projects. It is considered a de-facto standard in all Free Software projects, because it is in itself free software, and thus is installed by default on most free Unix available, notably most GNU/Linux distributions, and the various BSD incarnations.

If you are not familiar with CVS, it is highly suggested that you start with a primer on CVS, and get yourself familiar with all operations under CVS. The [CVS home site](https://web.archive.org/web/20071028144642/http://www.cyclic.com/) [(cache)](https://web.archive.org/web/20071028144642/http://www.nevrax.org/tikiwiki/tiki-view_cache.php?url=http%3A%2F%2Fwww.cyclic.com) should be a good starting point.

The [NeL](https://web.archive.org/web/20071028144642/http://www.nevrax.org/tikiwiki/tiki-index.php?page=NeL "no description") platform is managed under CVS, and a complete access to the corresponding CVS source tree is available below. You may pull any file off the source tree using your browser, check its history, and visually follow the evolution of the source, something which is always fascinating in itself.

Most people will want to pull a complete copy of the source however, something which is complex to do using the Web only. This server allows anonymous CVS to access (read-only) the CVS repository.

# How to download NeL: anonymous access to Nevrax internal CVS

(Refer to next section if your platform is MS Windows)
You're welcome to access the internal Nevrax CVS repository anonymously. You need to set your CVSROOT environment variable :

```
$ export 'CVSROOT=:pserver:anonymous@cvs.nevrax.org:/home/cvsroot'
```

Then do the command :

```
$ cvs login
```

![arrow](https://web.archive.org/web/20071028144642im_/http://www.nevrax.org/tikiwiki/img/smiles/icon_arrow.gif) Then enter the password, which is simply **"anonymous"**.
Once there, you may perform the command:

```
$ cvs -z3 checkout code
```

# How to download [NeL](https://web.archive.org/web/20071028144642/http://www.nevrax.org/tikiwiki/tiki-index.php?page=NeL "no description") on Windows
**Don't try to get files with cygwin/linux cvs**, you will not get valid files.(use wincvs or tortoise, they put correct endofline character(DOS format))

Wincvs :
When you first run [WinCVS](https://web.archive.org/web/20071028144642/http://www.nevrax.org/tikiwiki/tiki-index.php?page=WinCVS "no description"), it will ask you to configure preferences. (If you have previously run [WinCVS](https://web.archive.org/web/20071028144642/http://www.nevrax.org/tikiwiki/tiki-index.php?page=WinCVS "no description"), you can modivy these from the Admin menu.) Set your General preferences as follows:

- Authentication: pserver
- Path: /home/cvsroot
- Host address: cvs.nevrax.org
- Username: anonymous
- Cvsroot: :pserver:anonymous@cvs.nevrax.org:/home/cvsroot

Before you hit Okay, click on the Globals tab and configure the following:

- TCP/IP compression: checked, level 9

To Check Out Code :

- Admin -> Login, you have to use anonymous as password
- Remote -> Check out module -> module name = code

# What if the CVS server is not responding?

You can visit a FTP kindly provided by Funar at [ftp://ftp.another.org/pub/nevrax.org/snapshots/](https://web.archive.org/web/20071028144642/ftp://ftp.another.org/pub/nevrax.org/snapshots/). There you will find daily snapshots of [NeL](https://web.archive.org/web/20071028144642/http://www.nevrax.org/tikiwiki/tiki-index.php?page=NeL "no description") source (line breaks are in LF format, you may need to convert them to CRLF if you compile under Windows).

# SnowBall data

These data packages are required to use the compiled binaries of the [NeL](https://web.archive.org/web/20071028144642/http://www.nevrax.org/tikiwiki/tiki-index.php?page=NeL "no description") demonstration application ([SnowBalls](https://web.archive.org/web/20071028144642/http://www.nevrax.org/tikiwiki/tiki-index.php?page=SnowBalls "no description")).