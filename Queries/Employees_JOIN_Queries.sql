

-- Employee list for screens
SELECT
    e.Id,
    e.EmployeeCode, -- UNIQUE
    e.EmployeeNumber, -- UNIQUE
    e.FullEnName,
    d.DepartmentName, -- lookup table column
    b.BranchName, -- lookup table column
    p.PositionName, -- lookup table column
    e.Email, -- UNIQUE
    e.IsActive
FROM dbo.Employees e
LEFT JOIN dbo.Departments d ON d.Id = e.DepartmentId
LEFT JOIN dbo.Branches b ON b.Id = e.BranchId
LEFT JOIN dbo.Positions p ON p.Id = e.PositionId
WHERE e.IsDeleted = 0; -- condition






-- Full employee details
SELECT
    e.Id,
    e.EmployeeCode,
    e.EmployeeNumber,
    e.FullArName,
    e.FullEnName,
    d.DepartmentName,
    b.BranchName,
    s.SectorName,
    p.PositionName,
    pr.ProfessionName,
    c.CompanyName,
    e.Email,
    e.Phone,
    e.IsActive,
    e.IsLocked
FROM dbo.Employees e
LEFT JOIN dbo.Departments d ON d.Id = e.DepartmentId
LEFT JOIN dbo.Branches b ON b.Id = e.BranchId
LEFT JOIN dbo.Sectors s ON s.Id = e.SectorId
LEFT JOIN dbo.Positions p ON p.Id = e.PositionId
LEFT JOIN dbo.Professions pr ON pr.Id = e.ProfessionId
LEFT JOIN dbo.Companies c ON c.Id = e.CompanyId
WHERE e.IsDeleted = 0;





-- Employees with Departments.
SELECT
    e.FullEnName,
    d.DepartmentName
FROM dbo.Employees e
LEFT JOIN dbo.Departments d
ON d.Id = e.DepartmentId;





-- Employees with login accounts
SELECT
    e.Id,
    e.FullEnName,
    u.Username,
    CASE
        WHEN u.Id IS NULL THEN 0
        ELSE 1
    END AS HasUserAccount
FROM dbo.Employees e
LEFT JOIN dbo.Users u
    ON u.EmployeeId = e.Id
WHERE e.IsDeleted = 0;






-- Search employee
SELECT
    e.Id,
    e.EmployeeNumber,
    e.FullEnName,
    d.DepartmentName
FROM dbo.Employees e
LEFT JOIN dbo.Departments d ON d.Id = e.DepartmentId
WHERE
    e.IsDeleted = 0
    AND (
        e.EmployeeNumber LIKE '%Ahmed%'
        OR e.FullEnName LIKE '%Ahmed%'
        OR e.Email LIKE '%Ahmed%'
);






-- Return Employee name, username, role

SELECT
    e.FullEnName,
    e.Email,
    u.Username,
    r.RoleName
FROM dbo.Employees AS e
LEFT JOIN dbo.Users AS u
    ON u.EmployeeId = e.Id
LEFT JOIN dbo.UserRoles AS ur
    ON ur.UserId = u.Id
LEFT JOIN dbo.Roles AS r
    ON r.Id = ur.RoleId
WHERE e.Id = 5;









-- Employee full details

SELECT
    e.Id AS EmployeeId,
    e.FullEnName,
    d.DepartmentName,
    u.Username,
    r.RoleName,
    m.EnglishName AS ModuleName,
    p.PermissionName,
    e.Email

FROM dbo.Employees AS e

LEFT JOIN dbo.Users AS u
    ON u.EmployeeId = e.Id

LEFT JOIN dbo.Departments AS d
    ON d.Id = e.DepartmentId

LEFT JOIN dbo.UserRoles AS ur
    ON ur.UserId = u.Id

LEFT JOIN dbo.Roles AS r
    ON r.Id = ur.RoleId

LEFT JOIN dbo.RolePermissions AS rp
    ON rp.RoleId = r.Id

LEFT JOIN dbo.Permissions AS p
    ON p.Id = rp.PermissionId

LEFT JOIN dbo.Modules AS m
    ON m.Id = rp.ModuleId

-- WHERE e.Id = 6;

WHERE e.FullEnName = 'Sara Abdullah Hassan'
AND m.EnglishName = 'Tickets';











-- Validate employee permissions
DECLARE @EmployeeCode BIGINT = 'EMP002';

SELECT
    e.Id AS EmployeeId,
    e.FullEnName,
    r.RoleName,
    p.PermissionName,
    m.EnglishName AS ModuleName
FROM dbo.Employees e
INNER JOIN dbo.Users u
    ON u.EmployeeId = e.Id
INNER JOIN dbo.UserRoles ur
    ON ur.UserId = u.Id
INNER JOIN dbo.Roles r
    ON r.Id = ur.RoleId
INNER JOIN dbo.RolePermissions rp
    ON rp.RoleId = r.Id
INNER JOIN dbo.Permissions p
    ON p.Id = rp.PermissionId
INNER JOIN dbo.Modules m
    ON m.Id = rp.ModuleId
WHERE
    e.EmployeeCode = @EmployeeCode
    AND m.EnglishName = 'Tickets'
    AND p.PermissionName = 'Create';






-- employee and role
SELECT
    e.Id AS EmployeeId,
    e.FullEnName AS EmployeeName,
    r.RoleName
FROM dbo.Employees e
INNER JOIN dbo.Users u
    ON u.EmployeeId = e.Id
INNER JOIN dbo.UserRoles ur
    ON ur.UserId = u.Id
INNER JOIN dbo.Roles r
    ON r.Id = ur.RoleId
WHERE e.IsDeleted = 0
ORDER BY e.FullEnName, r.RoleName;








/*


-- Remove a specific role from a specific user
DELETE ur
FROM dbo.UserRoles ur
INNER JOIN dbo.Users u
    ON u.Id = ur.UserId
INNER JOIN dbo.Roles r
    ON r.Id = ur.RoleId
WHERE
    u.EmployeeId = 6
    AND r.RoleName = 'Support';


*/



