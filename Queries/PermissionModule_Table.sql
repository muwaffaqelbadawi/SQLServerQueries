

-- PermissionModule table
-- PermissionModule is a group of permissions



/*

CREATE TABLE [dbo].[PermissionModule] (

                    -- Primary Key --

    Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWSEQUENTIALID(),


    -- PermissionId
    PermissionId UNIQUEIDENTIFIER NOT NULL,




    -- PermissionName
    PermissionName NVARCHAR(100) NOT NULL UNIQUE,

    
);


*/








/*

 -- PermissionId (Permission.Id)
 ALTER TABLE [dbo].[PermissionModule]
 ADD
    PermissionId UNIQUEIDENTIFIER NOT NULL,

    CONSTRAINT PermissionModule_PermissionId_Permissions
    FOREIGN KEY (PermissionId)
    REFERENCES [dbo].[Permissions](Id)

*/








-- Drop this table
-- DROP TABLE [dbo].[PermissionModule]







