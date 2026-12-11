

-- Employees CreateUser Trigger

-- Trigger




CREATE OR ALTER TRIGGER TR_Employees_CreateUser
ON [dbo].[Employees]
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @DefaultRoleId INT;

    SELECT @DefaultRoleId = r.Id
    FROM dbo.Roles r
    WHERE r.RoleCode = 'EMPLOYEE';

    INSERT INTO [dbo].[Users]
    (
        EmployeeId,
        RoleId,

        UserCode,
        FullArName,
        FullEnName,

        Username,
        NormalizedUserName,

        Email,
        NormalizedEmail,

        PasswordHash,
        PasswordSalt,

        FailedLoginAttempts,
        IsActive,
        IsLocked,
        IsDeleted,

        ForcePasswordChange,

        CreatedAt
    )
    SELECT
        i.Id,
        @DefaultRoleId,

        i.EmployeeCode,
        i.FullArName,
        i.FullEnName,

        i.EmployeeCode,
        UPPER(i.EmployeeCode),

        i.Email,
        UPPER(i.Email),

        CONVERT(VARBINARY(256), HASHBYTES('SHA2_256', CONCAT(NEWID(), i.EmployeeCode, i.Email))),
        CONVERT(VARBINARY(128), NEWID()),

        0,
        i.IsActive,
        0,
        0,

        1,

        SYSUTCDATETIME()
    FROM inserted i
    WHERE NOT EXISTS
    (
        SELECT 1
        FROM dbo.Users u
        WHERE u.EmployeeId = i.Id
    );
END;





