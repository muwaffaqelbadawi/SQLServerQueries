

-- Creat a new user and link it to Employee

INSERT INTO dbo.Users
(
      EmployeeId, -- Employee.Id
      Username,
      NormalizedUsername,
      Email,
      NormalizedEmail,
      CreatedById, -- User.Id
      CreatedAt
)
VALUES
(
    3,
    'ahmed.ali',
    'ahmed.ali',
    'ahmed@company.com',
    'ahmed@company.com',
    NULL,
    SYSUTCDATETIME()
);





