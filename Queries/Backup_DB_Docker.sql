/*

-- STEP (1)

-- SQL Server writes directly to the Windows-backed folder using

BACKUP DATABASE [HelpDeskDB]
TO DISK = N'/var/opt/mssql/backup/HelpDeskDB.bak' -- the back up volume inside container
WITH CHECKSUM, INIT, STATS = 10;

*/


/*

-- STEP (2)

-- Verify thre backup
RESTORE VERIFYONLY
FROM DISK = N'/var/opt/mssql/backup/HelpDeskDB.bak'
WITH CHECKSUM;

*/

/*

STEP (3): Verify

SELECT
    SERVERPROPERTY('ProductVersion') AS ProductVersion,
    @@VERSION AS SqlServerVersion;

SELECT name, state_desc
FROM sys.databases
WHERE name = 'HelpDeskTestDB';

*/

/*

BACKUP DATABASE [HelpDeskDB]
TO DISK = N'/var/opt/mssql/backup/HelpDeskDB.bak'
WITH
    COPY_ONLY,
    CHECKSUM,
    INIT,
    STATS = 10;

*/
