---
title: PHP Errors
description: 
published: true
date: 2026-11-11T09:20:00.000Z
tags: 
editor: markdown
dateCreated: 2019-11-24T12:04:36.962Z
---

Deprecated: Methods with the same name as their class will not be constructors in a future version of PHP; sql_db has a deprecated constructor in /var/www/core.ryzom.dev/public_php/admin/functions_mysqli.php on line 34

Deprecated: Methods with the same name as their class will not be constructors in a future version of PHP; sql_db_string has a deprecated constructor in /var/www/core.ryzom.dev/public_php/admin/functions_mysqli.php on line 268

Deprecated: Methods with the same name as their class will not be constructors in a future version of PHP; Smarty has a deprecated constructor in /var/www/core.ryzom.dev/public_php/admin/smarty/Smarty.class.php on line 64

Deprecated: Methods with the same name as their class will not be constructors in a future version of PHP; CMemStream has a deprecated constructor in /var/www/core.ryzom.dev/public_php/admin/nel/nel_message.php on line 16

Deprecated: Methods with the same name as their class will not be constructors in a future version of PHP; CMessage has a deprecated constructor in /var/www/core.ryzom.dev/public_php/admin/nel/nel_message.php on line 103

*The two errors below come from the AMS, the old account management system, which has since been removed from the web services. They are kept as a record.*

Deprecated: __autoload() is deprecated, use spl_autoload_register() instead in /var/www/core.ryzom.dev/private_php/ams/libinclude.php on line 6

Fatal error: Uncaught PDOException: SQLSTATE[HY000]: General error: 1364 Field 'Value' doesn't have a default value in /var/www/core.ryzom.dev/private_php/ams/autoload/dblayer.php:113 Stack trace: #0 /var/www/core.ryzom.dev/private_php/ams/autoload/dblayer.php(113): PDOStatement->execute() #1 /var/www/core.ryzom.dev/private_php/ams/plugins/Domain_Management/Domain_Management.php(167): DBLayer->executeWithoutParams('INSERT INTO `se...') #2 /var/www/core.ryzom.dev/private_php/ams/autoload/plugincache.php(270): domain_management_hook_activate() #3 /var/www/core.ryzom.dev/public_php/ams/index.php(144): Plugincache::loadHooks() #4 {main} thrown in /var/www/core.ryzom.dev/private_php/ams/autoload/dblayer.php on line 113