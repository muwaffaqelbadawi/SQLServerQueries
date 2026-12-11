
/*

-- Force disconnect and Drop a database
USE master;
GO

ALTER DATABASE [HelpDeskDB]
SET SINGLE_USER
WITH ROLLBACK IMMEDIATE;
GO

DROP DATABASE [HelpDeskDB];
GO

*/





/*

CREATE SCHEMA Auth;
go


CREATE SCHEMA Business;
go

*/


/*

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Users'
AND TABLE_SCHEMA = 'Auth'

*/



-- DATETIME
-- DATETIME2
-- DATETIMEOFFSET

-- UNIQUEIDENTIFIER = Guid (Globally Unique Identifier)
-- NEWID() = Guid.NewGuid() (generating a new Guid)
-- INT = int (ato incrementing via IDENTITY)

-- IDENTITY(seed, increment)

-- INSERT INTO TABLE_NAME (COLUMN_NAME) VALUES ('some_chars')

-- LIKE '%CanClose%' (Query Index - scan entire table)
-- LIKE 'CanClose%' (jump to index directly)






/*
-- Show all the tables in the DB (without views)

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

SELECT name
FROM sys.tables;

*/


-- Drop a table
-- DROP TABLE [dbo].[UserPermissions]
-- DROP TABLE [dbo].[Tickets]
--DROP TABLE [dbo].[TicketAttachments]
-- DROP TABLE [dbo].[TicketComments]
--DROP TABLE [dbo].[TicketHistory]

-- DROP TABLE [dbo].[PermissionModules]


/*

CREATE DATABASE PMS

*/


/*

FK_<Table>_<Column>_<ReferencedTable> -- Common naming pattern
CONSTRAINT FK_Users_RoleId_Roles

*/



/*-


Add a new column to a table

ALTER TABLE [dbo].[User]
ADD RoleId UNIQUEIDENTIFIER
FOREIGN KEY (Id)
REFERENCES [dbo].[Roles](Id); -- add RoleId column to user table


*/



/*
Add columns seperately

ALTER TABLE [dbo].[User]
ADD PasswordHash NVARCHAR(255) NOT NULL;

ALTER TABLE [dbo].[User]
ADD LastPasswordChangedAt DATETIME2 NULL DEFAULT GETUTCDATE();

ALTER TABLE [dbo].[User]
ADD FailedLoginAttempts INT DEFAULT 0;

ALTER TABLE [dbo].[User]
ADD IsLocked BIT DEFAULT 0;
*/

/*

ALTER TABLE [dbo].[User]
ADD PasswordHash NVARCHAR(255) NULL;

*/



-- UPDATE [dbo].[Users]
-- SET PasswordHash = 'TEMP_HASH'; -- or real migrated value

-- ALTER TABLE [dbo].[Users]
-- ALTER COLUMN PasswordHash NVARCHAR(255) NOT NULL;



/*
Add columns in bulk

ALTER TABLE [dbo].[User]
ADD 
    PasswordHash NVARCHAR(255) NOT NULL,
    LastPasswordChangedAt DATETIME2 NULL DEFAULT GETUTCDATE(),
    FailedLoginAttempts INT NOT NULL DEFAULT 0,
    IsLocked BIT NOT NULL DEFAULT 0;
*/








-- SELECT @@VERSION;

 /*


SELECT name, compatibility_level
FROM sys.databases
WHERE name = DB_NAME();

 */


 -- ALTER DATABASE [HelpDesk]
 -- SET COMPATIBILITY_LEVEL = 170;




 /*


 SELECT name, type_desc
FROM sys.objects
WHERE name LIKE '%diagram%';


*/


/*

SELECT 
    name,
    SUSER_SNAME(owner_sid) AS DatabaseOwner
FROM sys.databases
WHERE name = DB_NAME();

*/


-- ALTER AUTHORIZATION ON DATABASE::HelpDesk TO sa;




/*

SELECT 
    name,
    SUSER_SNAME(owner_sid) AS DatabaseOwner
FROM sys.databases
WHERE name = 'HelpDesk';

*/




/*

SELECT 
    name,
    is_disabled,
    is_not_trusted
FROM sys.foreign_keys;

*/




/*

-- Display all the tables with their schemas for a DB

SELECT 
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_SCHEMA, TABLE_NAME;

*/
