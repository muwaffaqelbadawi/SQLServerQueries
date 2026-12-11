

-- Lookup table


-- Roles Table


/*

CREATE TABLE [Auth].[Roles] (

                    -- Primary Key
    Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWSEQUENTIALID(),


    -- RoleCode
    RoleCode NVARCHAR(50) UNIQUE,

    -- RoleName
    RoleName NVARCHAR(50) NOT NULL UNIQUE,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0 
);

*/





/*

INSERT INTO [dbo].[Roles]
(
    RoleCode,
    RoleName,
    IsActive,
    SortOrder
)
VALUES
       -- ('SUPERADMIN', 'SuperAdmin', 1, 1),
       -- ('ADMIN', 'Admin', 1, 2),
       -- ('SUPPORT', 'Support',1, 3),
       -- ('AGENT', 'Agent', 1, 4)
       -- ('PROJECTMANAGER', 'ProjectManager', 1, 5)
*/





/*

 UPDATE [Auth].[Roles]
 SET ConcurrencyStamp = CAST(NEWID() AS NVARCHAR(250))
 WHERE ConcurrencyStamp IS NULL;

*/





-- Drop this table
--DROP TABLE [dbo].[Roles]


