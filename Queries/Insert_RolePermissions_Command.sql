

-- Insert role, module, permission into RolePermissions


-- SuperAdmin should have the ultimate authority (basically Thanos 😂)
-- It has all the permissions in all modules

INSERT INTO dbo.RolePermissions
(
    RoleId,
    ModuleId,
    PermissionId
)
SELECT
    r.Id,
    m.Id,
    p.Id
FROM dbo.Roles r
INNER JOIN dbo.Modules m ON 1 = 1
INNER JOIN dbo.Permissions p ON 1 = 1
WHERE r.RoleName = 'SuperAdmin';







/*

DECLARE @RoleName NVARCHAR(100) = 'Admin';
DECLARE @ModuleName NVARCHAR(100) = 'Tickets';

INSERT INTO dbo.RolePermissions
(
    RoleId,
    ModuleId,
    PermissionId
)
SELECT
    r.Id, -- Role
    m.Id, -- Module
    p.Id -- Permission
FROM dbo.Roles AS r
CROSS JOIN dbo.Modules AS m
CROSS JOIN dbo.Permissions AS p
WHERE
    r.RoleName = 'Support'
    AND m.EnglishName = 'Tickets'
    AND p.PermissionName = 'View';

*/





