

-- 1. Retrieve all employees

SELECT *
FROM [dbo].[Employees];





-- 2. Retrieve active employees only
SELECT
    Id,
    EmployeeCode,
    FullArName,
    FullEnName
FROM dbo.Employees
WHERE
    IsActive = 1
    AND IsDeleted = 0;



-- 3. Retrieve assignable employees
SELECT
    Id,
    EmployeeCode,
    FullEnName
FROM dbo.Employees
WHERE
    IsActive = 1
    AND IsLocked = 0
    AND IsDeleted = 0;



-- 4. Retrieve locked employees
SELECT
    Id,
    EmployeeCode,
    FullEnName
FROM dbo.Employees
WHERE IsLocked = 1;



-- 5. Retrieve inactive employees
SELECT
    Id,
    EmployeeCode,
    FullEnName
FROM dbo.Employees
WHERE
    IsActive = 0
    AND IsDeleted = 0;


-- 6. Exclude deleted employees
SELECT
    Id,
    EmployeeCode,
    FullEnName
FROM dbo.Employees
WHERE IsDeleted = 0;



-- 7. Search by employee name
SELECT
    Id,
    EmployeeCode,
    FullEnName
FROM dbo.Employees
WHERE FullEnName LIKE '%Ahmed%';






-- 8. Search by email
SELECT
    FullEnName,
    Email
FROM dbo.Employees
WHERE Email LIKE '%company.com%';






-- 9. Count employees by status
SELECT
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN IsActive = 1 THEN 1 ELSE 0 END) AS ActiveEmployees,
    SUM(CASE WHEN IsLocked = 1 THEN 1 ELSE 0 END) AS LockedEmployees,
    SUM(CASE WHEN IsDeleted = 1 THEN 1 ELSE 0 END) AS DeletedEmployees
FROM dbo.Employees;






-- 10. Basic ordering
SELECT
    EmployeeCode,
    FullEnName
FROM dbo.Employees
WHERE IsDeleted = 0
ORDER BY FullEnName;





