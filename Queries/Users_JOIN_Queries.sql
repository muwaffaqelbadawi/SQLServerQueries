

SELECT
    u.UserName,
    u.Email,
    us.Name
FROM Auth.Users u
LEFT JOIN Auth.UserStatuses us
    ON us.Id = u.StatusId

WHERE us.Code = 'ACTIVE';



SELECT
    u.UserName,
    u.Email,
    r.Name
FROM Auth.Users u
INNER JOIN Auth.UserRoles ur
    ON ur.UserId = u.Id
INNER JOIN Auth.Roles r
    ON r.Id = ur.RoleId

WHERE r.Code = 'SuperAdmin';



























-- Show users with name, user, email, role
SELECT
    e.FullEnName,
    u.Username,
    u.Email,
    r.Name
FROM Auth.Users AS u
LEFT JOIN Business.Employees AS e
    ON e.Id = u.EmployeeId
LEFT JOIN Auth.UserRoles AS ur
    ON ur.UserId = u.Id
LEFT JOIN Auth.Roles AS r
    ON r.Id = ur.RoleId;




-- 2. Basic user profile (Employee + User)
SELECT
    e.Id AS EmployeeId,
    e.FullEnName,
    u.Email AS UserEmail,
    u.Id AS UserId,
    u.Username,
    u.StatusId,
    d.Name,
    e.CompanyId

FROM Business.Employees e
LEFT JOIN Auth.Users u
    ON u.EmployeeId = e.Id

LEFT JOIN Business.Departments d
    ON d.Id = e.DepartmentId
WHERE e.StatusId = 0;







-- User with Role (Identity + Authorization)
SELECT
    e.Id AS EmployeeId,
    e.FullEnName,
    u.Username,
    r.Name

FROM Business.Employees e
LEFT JOIN Auth.Users u
    ON u.EmployeeId = e.Id
LEFT JOIN Auth.UserRoles ur
    ON ur.UserId = u.Id
LEFT JOIN Auth.Roles r
    ON r.Id = ur.RoleId
WHERE e.StatusId = 0;





-- User Permissions (Full RBAC view)
SELECT
    e.Id AS EmployeeId,
    e.FullEnName,
    u.Username,
    r.Name,
    m.Name AS ModuleName,
    p.Name

FROM Business.Employees e
LEFT JOIN Auth.Users u
    ON u.EmployeeId = e.Id
LEFT JOIN Auth.UserRoles ur
    ON ur.UserId = u.Id
LEFT JOIN Auth.Roles r
    ON r.Id = ur.RoleId
LEFT JOIN Auth.RolePermissionModules rpm
    ON rpm.RoleId = r.Id
LEFT JOIN Auth.Modules m
    ON m.Id = rpm.ModuleId
LEFT JOIN Auth.Permissions p
    ON p.Id = rpm.PermissionId
WHERE e.StatusId = 0;





-- Users + Ticket involvement
SELECT
    e.FullEnName AS CreatedBy,
    t.TicketNumber,
    t.Title,
    s.Name
FROM Business.Employees e
LEFT JOIN Auth.Users u
    ON e.Id = u.EmployeeId
LEFT JOIN Business.Tickets t
    ON t.CreatedById = u.Id
LEFT JOIN Business.TicketStatuses s
    ON s.Id = t.StatusId
    
WHERE e.SectorId = 0;






-- Tickets assigned to user (Employee name)
SELECT
    e.FullEnName AS AssignedTo,
    t.TicketNumber,
    t.Title,
    s.Name
FROM business.Tickets t
LEFT JOIN Auth.Users u
    ON t.AssignedToId = u.Id
LEFT JOIN business.Employees e
    ON u.EmployeeId = e.Id
LEFT JOIN business.TicketStatuses s
    ON s.Id = t.StatusId
WHERE e.StatusId = 0;







-- Ticket creator (Employee name)
SELECT
    e.FullEnName AS AssignedTo,
    creatorEmp.FullEnName AS CreatedBy,
    t.TicketNumber,
    t.Title,
    s.Name
FROM business.Tickets t
LEFT JOIN Auth.Users assignedUser
    ON t.AssignedToId = assignedUser.Id
LEFT JOIN business.Employees e
    ON assignedUser.EmployeeId = e.Id
LEFT JOIN Auth.Users creatorUser
    ON t.CreatedById = creatorUser.Id
LEFT JOIN business.Employees creatorEmp
    ON creatorUser.EmployeeId = creatorEmp.Id
LEFT JOIN business.TicketStatuses s
    ON s.Id = t.StatusId
WHERE e.StatusId = 0;








-- Check if employee is allowed to be Support (SELECT validation)
SELECT
    e.Id AS EmployeeId,
    e.FullEnName,
    d.Name,

    CASE
        WHEN d.Code = 'IT' THEN 1
        ELSE 0
    END AS CanBeSupport

FROM Business.Employees e
LEFT JOIN Business.Departments d
    ON d.Id = e.DepartmentId;






-- Filter ONLY valid Support employees
SELECT
    e.Id AS EmployeeId,
    e.FullEnName,
    d.Name
FROM Business.Employees e
INNER JOIN Business.Departments d
    ON d.Id = e.DepartmentId
WHERE d.Code = 'IT';










-- Full User Activity View (Best Admin Query)
SELECT
    e.Id AS EmployeeId,
    e.FullEnName,
    u.Username,
    r.Name,

    COUNT(DISTINCT tc.Id) AS TicketsCreated,
    COUNT(DISTINCT ta.Id) AS TicketsAssigned

FROM Business.Employees e
LEFT JOIN Auth.Users u
    ON u.EmployeeId = e.Id
LEFT JOIN Auth.UserRoles ur
    ON ur.UserId = u.Id
LEFT JOIN Auth.Roles r
    ON r.Id = ur.RoleId

LEFT JOIN Business.Tickets tc
    ON tc.CreatedById = u.Id

LEFT JOIN Business.Tickets ta
    ON ta.AssignedToId = u.Id

GROUP BY
    e.Id, e.FullEnName, u.Username, r.Name;








