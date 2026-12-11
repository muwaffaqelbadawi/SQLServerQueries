

-- Role
-- SELECT Id FROM [dbo].[Roles] WHERE RoleName = 'Admin';


-- Module
-- SELECT Id FROM [dbo].[Modules] WHERE EnglishName = 'Tickets';



-- Permission
-- SELECT Id FROM [dbo].[Permissions]  WHERE PermissionName = 'Update';







-- /*

-- Admin role

DECLARE @AdminRoleId UNIQUEIDENTIFIER;
SELECT @AdminRoleId = Id
FROM [dbo].[Roles]
WHERE RoleName = 'Admin';


-- */




/*

-- Tickets module

-- Select the module where the column EnglishName = Tickets

DECLARE @TicketsModuleId INT;
SELECT @TicketsModuleId = Id
FROM [dbo].[Modules]
WHERE EnglishName = 'Tickets';

*/








 /*

-- Reports module

-- Select the module where the column EnglishName = Reports

DECLARE @ReportsModuleId INT;
SELECT @ReportsModuleId = Id
FROM [dbo].[Modules]
WHERE EnglishName = 'Reports';

 */










/*

-- Dashboard module

-- Select the module where the column EnglishName = Dashboard

DECLARE @DashboardModuleId INT;
SELECT @DashboardModuleId = Id
FROM [dbo].[Modules]
WHERE EnglishName = 'Dashboard';

*/







-- /*

-- Settings module

-- Select the module where the column EnglishName = Settings

DECLARE @SettingsModuleId INT;
SELECT @SettingsModuleId = Id
FROM [dbo].[Modules]
WHERE EnglishName = 'Settings';

-- */








/*

DECLARE @UpdatePermissionId UNIQUEIDENTIFIER;
SELECT @UpdatePermissionId = Id
FROM [dbo].[Permissions]
WHERE PermissionName  = 'View';

*/






/*

INSERT INTO [dbo].[RolePermissions] (RoleId, ModuleId, PermissionId)
VALUES (@AdminRoleId, @TicketsModuleId, @UpdatePermissionId);

*/





 /*

-- The Admin role in the Ticket module has these permissions


-- Insert in the Tickets module

INSERT INTO [dbo].[RolePermissions] (RoleId, ModuleId, PermissionId)
SELECT 
    @AdminRoleId, -- Admin Role
    @TicketsModuleId, -- Tickets module
    p.Id
FROM [dbo].[Permissions] p
WHERE p.[PermissionName] IN ('Approve', 'Assign', 'Create', 'Reject', 'Submit', 'Update', 'View') -- Permissions
-- No duplication
AND NOT EXISTS (
    SELECT 1
    FROM [dbo].[RolePermissions] rp
    WHERE rp.RoleId = @AdminRoleId
      AND rp.ModuleId = @TicketsModuleId
      AND rp.PermissionId = p.Id
);

 */










/*


-- Insert Admin permissions in the Reports module

INSERT INTO [dbo].[RolePermissions] (RoleId, ModuleId, PermissionId)
SELECT 
    @AdminRoleId, -- Admin role
    @ReportsModuleId, -- Reports module
    p.Id
FROM [dbo].[Permissions] p
WHERE p.[PermissionName] = 'View' -- Permissions
-- No duplication
AND NOT EXISTS (
    SELECT 1
    FROM [dbo].[RolePermissions] rp
    WHERE rp.RoleId = @AdminRoleId
      AND rp.ModuleId = @ReportsModuleId
      AND rp.PermissionId = p.Id
);


*/





/*


-- Insert Admin permissions in the Dashboard module

INSERT INTO [dbo].[RolePermissions] (RoleId, ModuleId, PermissionId) -- PK of the table
SELECT 
    @AdminRoleId, -- Admin role
    @DashboardModuleId, -- Dashboard module
    p.Id
FROM [dbo].[Permissions] p
WHERE p.[PermissionName] = 'View' -- Permissions
-- No duplication
AND NOT EXISTS (
    SELECT 1
    FROM [dbo].[RolePermissions] rp
    WHERE rp.RoleId = @AdminRoleId
      AND rp.ModuleId = @DashboardModuleId
      AND rp.PermissionId = p.Id
);


*/











-- /*


-- Insert Admin permissions in the Settings module

INSERT INTO [dbo].[RolePermissions] (RoleId, ModuleId, PermissionId) -- PK of the table
SELECT 
    @AdminRoleId, -- Admin role
    @SettingsModuleId, -- Settings module
    p.Id
FROM [dbo].[Permissions] p
WHERE p.[PermissionName] IN  ('View', 'Update') -- Permissions
-- No duplication
AND NOT EXISTS (
    SELECT 1
    FROM [dbo].[RolePermissions] rp
    WHERE rp.RoleId = @AdminRoleId
      AND rp.ModuleId = @SettingsModuleId
      AND rp.PermissionId = p.Id
);


-- */













/*

-- Insert in multiple modules

INSERT INTO [dbo].[RolePermissions] (RoleId, ModuleId, PermissionId)
SELECT 
    @AdminRoleId, -- Admin role
    m.Id,
    p.Id
FROM [dbo].[Modules] m -- Modules
JOIN [dbo].[Permissions] p -- Permissions
ON p.PermissionName IN ('Approve', 'Assign', 'Create', 'Reject', 'Submit', 'Update', 'View') -- PermissionName in Permissions table
WHERE m.EnglishName IN ('Settings', 'Tickets', 'Reports') -- For modules (Settings, Tickets, Reports) in Modules table

AND NOT EXISTS (
    SELECT 1
    FROM [dbo].[RolePermissions] rp
    WHERE rp.[RoleId] = @AdminRoleId
      AND rp.[ModuleId] = m.Id
      AND rp.[PermissionId] = p.Id


*/












