

-- Full RBAC pipeline


-- STEP 1

-- Employee creation (BUSINESS DATA)

INSERT INTO dbo.Employees
(
    EmployeeCode,
    EmployeeNumber,
    FullArName,
    FullEnName,
    DepartmentId,
    BranchId,
    SectorId,
    PositionId,
    ProfessionId,
    CompanyId,
    Email,
    Phone,
    IsActive,
    IsLocked,
    IsDeleted
)
VALUES
(
    'EMP001',
    '100001',
    N'أحمد محمد علي',
    'Ahmed Mohamed Ali',
    1,
    1,
    1,
    2,
    2,
    1,
    'ahmed.ali@company.com',
    '0551000001',
    1,
    0,
    0
)





-- STEP 2

-- User creation (AUTHENTICATION SETUP)

INSERT INTO dbo.Users
(
    UserCode,
    EmployeeId,
    Username,
    NormalizedUserName,
    PasswordHash,
    PasswordSalt,
    ForcePasswordChange,
    IsActive,
    IsLocked,
    IsDeleted,
    CreatedAt
)
VALUES
(
    'USR001',
    5,
    'ahmed.ali',
    UPPER('ahmed.ali'),
    HASHBYTES('SHA2_256', 'TempPassword123'),
    CONVERT(VARBINARY(128), NEWID()),
    1,
    1,
    0,
    0,
    GETDATE()
);





-- STEP 3

-- Role assignment (AUTHORIZATION SETUP)

INSERT INTO dbo.UserRoles
(
    UserId,
    RoleId
)
SELECT
    u.Id,
    r.Id
FROM dbo.Users AS u
INNER JOIN dbo.Roles AS r
    ON r.RoleName = 'Agent'
WHERE u.EmployeeId = 6;





-- STEP 4

-- Role → Permissions mapping (SYSTEM CONFIGURATION)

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
    r.RoleName = 'Agent'
    AND m.EnglishName = 'Tickets'
    AND p.PermissionName = 'Create';






-- STEP 5

-- Modules & Permissions (STATIC CONFIG)






