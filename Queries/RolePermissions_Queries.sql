

-- Show all permissions that "Admin" has on "Tickets"

DECLARE @AdminRoleId UNIQUEIDENTIFIER;
DECLARE @TicketsModuleId INT;

SELECT @AdminRoleId = Id FROM Roles WHERE RoleName = 'Admin';
SELECT @TicketsModuleId = Id FROM Modules WHERE EnglishName = 'Tickets';

SELECT 
    p.PermissionName
FROM RolePermissions rp
JOIN Permissions p ON p.Id = rp.PermissionId
WHERE rp.RoleId = @AdminRoleId
  AND rp.ModuleId = @TicketsModuleId
ORDER BY p.PermissionName;




SELECT
    Id,
    RoleName
FROM dbo.Roles;





-- show role, module, permission associated with the role support
SELECT
    r.RoleName,
    rp.ModuleId,
    rp.PermissionId
FROM dbo.Roles AS r
LEFT JOIN dbo.RolePermissions AS rp
    ON rp.RoleId = r.Id
WHERE r.RoleName = 'Support';



