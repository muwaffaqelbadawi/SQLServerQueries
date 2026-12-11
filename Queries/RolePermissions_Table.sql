

-- RolePermissions table

-- Each row is a point in a 3D space:

-- Role × Module × Permission



 -- /*

CREATE TABLE [dbo].[RolePermissions] (

                    -- Primary Key
    CONSTRAINT Id PRIMARY KEY (RoleId, ModuleId, PermissionId),



    -- RoleId (Roles.Id)
    RoleId UNIQUEIDENTIFIER NOT NULL,

    -- ModuleId (Modules.Id)
    ModuleId INT NOT NULL,

    -- PermissionId (Permissions.Id)
    PermissionId UNIQUEIDENTIFIER NOT NULL,

    
                    


                    -- This table Foreign Keys References --

    -- RoleId (Roles.Id)
    CONSTRAINT RolePermissions_RoleId_Roles
    FOREIGN KEY (RoleId)
    REFERENCES [dbo].[Roles](Id),

    -- ModuleId
    CONSTRAINT RolePermissions_ModuleId_Modules
    FOREIGN KEY (ModuleId)
    REFERENCES [dbo].[Modules](Id),

    -- PermissionId (Permissions.Id)
    CONSTRAINT RolePermissions_PermissionId_Permissions
    FOREIGN KEY (PermissionId)
    REFERENCES [dbo].[Permissions](Id)
);



 -- */



  /*


ALTER TABLE [dbo].[RolePermissions]
ADD
    -- CONSTRAINT RolePermissions_ModuleId_Modules
    -- FOREIGN KEY (ModuleId)
    -- REFERENCES [dbo].[Modules](Id)


    CONSTRAINT RolePermissions_PermissionId_Permissions
    FOREIGN KEY (PermissionId)
    REFERENCES [dbo].[Permissions](Id)



 */


 /*

 INSERT INTO [dbo].[RolePermissions] (RoleId, ModuleId, PermissionId)
 VALUES 
 ('Admin', 'Tickets', 'View'),
 ('Admin', 'Tickets', 'Create'),
 ('Admin', 'Tickets', 'Update'),
 ('Admin', 'Tickets', 'Delete'),
 ('Admin', 'Tickets', 'Assign')

 */





 -- Admin × ALL Modules × ALL Permissions
 -- Checkif the role exist





  /*

 INSERT INTO [dbo].[RolePermissions] (RoleId, ModuleId, PermissionId)
 SELECT 
    r.Id,
    m.Id,
    p.Id
 FROM [dbo].[Roles] r
 CROSS JOIN Modules m
 CROSS JOIN Permissions p
 WHERE r.RoleName = 'Admin'
 AND NOT EXISTS (
     SELECT 1
     FROM RolePermissions rp
     WHERE rp.RoleId = r.Id
       AND rp.ModuleId = m.Id
       AND rp.PermissionId = p.Id
);

 */







 /*

SELECT 1
FROM Users u
JOIN UserRoles ur ON ur.UserId = u.Id
JOIN RolePermissions rp ON rp.RoleId = ur.RoleId
JOIN Modules m ON m.Id = rp.ModuleId
JOIN Permissions p ON p.Id = rp.PermissionId
WHERE u.Id = @UserId
  AND m.EnglishName = 'Tickets'
  AND p.PermissionName = 'Delete';


*/





/*

SELECT *
FROM [dbo].[Roles]
WHERE Id = '27C23C00-0B37-F111-BB64-E88088F6E346';


-- Drop this table
-- DROP TABLE [dbo].[RolePermissions]

*/







