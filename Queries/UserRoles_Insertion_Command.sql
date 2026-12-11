

-- /*

-- Insert into UserRoles

-- Assign the Support role to employee 5 (the user that associated with employee 5)


DECLARE @EmployeeId INT = 3;
DECLARE @RoleName NVARCHAR(200) = 'Admin';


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
    ON r.RoleName = @RoleName
WHERE u.EmployeeId = @EmployeeId;




-- */






