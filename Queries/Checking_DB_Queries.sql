

/*

SELECT name
FROM sys.databases
WHERE name NOT IN ('master','model','msdb','tempdb','HelpDesk_Dev');

*/


/*

DECLARE @KeepDatabase SYSNAME = 'HelpDesk_Dev';
DECLARE @sql NVARCHAR(MAX) = N'';

SELECT @sql += '
ALTER DATABASE [' + name + '] SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
DROP DATABASE [' + name + '];'
FROM sys.databases
WHERE name NOT IN (
    'master',
    'model',
    'msdb',
    'tempdb',
    @KeepDatabase
);

PRINT @sql;   -- review first
EXEC sp_executesql @sql;

*/



/*

SELECT name
FROM sys.databases
ORDER BY name;

*/



/*

SELECT 
    name,
    compatibility_level
FROM sys.databases;

*/

-- SELECT @@VERSION;


/*

SELECT
    SERVERPROPERTY('ProductVersion') AS ProductVersion,
    SERVERPROPERTY('ProductLevel') AS ProductLevel,
    SERVERPROPERTY('Edition') AS Edition;

*/



/*

SELECT
    DB_NAME(database_id) AS DatabaseName,
    CAST(SUM(size) * 8 / 1024.0 AS DECIMAL(10,2)) AS SizeMB
FROM sys.master_files
GROUP BY database_id
ORDER BY SizeMB DESC;

*/