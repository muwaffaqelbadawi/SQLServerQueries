/*
Tickets
    │
    ▼
Users
    │
    ▼
Employees
    │
    ▼
Departments
    │
    ▼
Companies
*/


SELECT
    t.Title,
    t.TicketNumber
FROM Business.Tickets t

INNER JOIN Business.TicketStatuses ts
    ON ts.Id = t.TicketStatusId
INNER JOIN Business.TicketPriorities tp
    ON tp.Id = t.TicketPriorityId
INNER JOIN Auth.Users u
    ON u.Id = t.CreatedById
INNER JOIN Business.Employees e
    ON e.Id = u.EmployeeId
INNER JOIN Business.Departments d
    ON d.Id = e.DepartmentId

WHERE ts.Code = 'OPEN'



-- Ticket information
SELECT
    t.Id AS TicketId,
    t.TicketNumber,
    t.Title,
    t.TicketDescription,
    t.CategoryId,
    t.StatusId,
    t.PriorityId,
    t.CreatedAt,
    t.UpdatedAt,
    t.CompletedAt,
    t.EmployeeDueDate,
    t.AdminDueDate,
    t.IsOverdue,
    t.IsActive,

    -- Created By Employee
    creator.Id AS CreatedByEmployeeId,
    creator.EmployeeCode AS CreatedByEmployeeCode,
    creator.FullEnName AS CreatedByEmployeeName,
    creator.Email AS CreatedByEmail,

    -- Assigned To Employee
    assignee.Id AS AssignedToEmployeeId,
    assignee.EmployeeCode AS AssignedToEmployeeCode,
    assignee.FullEnName AS AssignedToEmployeeName,
    assignee.Email AS AssignedToEmail,

    -- Updated By Employee
    updater.Id AS UpdatedByEmployeeId,
    updater.EmployeeCode AS UpdatedByEmployeeCode,
    updater.FullEnName AS UpdatedByEmployeeName,
    updater.Email AS UpdatedByEmail,

    -- Assigned Employee User
    u.Id AS UserId,
    u.Username,
    u.LastLoginAt,

    -- Assigned Employee Role
    r.Id AS RoleId,
    r.RoleCode,
    r.RoleName,

    -- Assigned Employee Permission
    p.Id AS PermissionId,
    p.PermissionName,

    -- Module
    m.Id AS ModuleId,
    m.EnglishName AS ModuleName

FROM dbo.Tickets t

-- Ticket creator
LEFT JOIN dbo.Employees creator
    ON creator.Id = t.CreatedByEmployeeId

-- Ticket assignee
LEFT JOIN dbo.Employees assignee
    ON assignee.Id = t.AssignedToEmployeeId

-- Ticket updater
LEFT JOIN dbo.Employees updater
    ON updater.Id = t.UpdatedByEmployeeId

-- User account for assigned employee
LEFT JOIN dbo.Users u
    ON u.EmployeeId = assignee.Id

-- Roles
LEFT JOIN dbo.UserRoles ur
    ON ur.UserId = u.Id

LEFT JOIN dbo.Roles r
    ON r.Id = ur.RoleId

-- Permissions
LEFT JOIN dbo.RolePermissions rp
    ON rp.RoleId = r.Id

LEFT JOIN dbo.Permissions p
    ON p.Id = rp.PermissionId

LEFT JOIN dbo.Modules m
    ON m.Id = rp.ModuleId

WHERE
    t.IsDeleted = 0;

-- 1- Ticket + Employee
SELECT
    ticket.Id,
    ticket.TicketNumber,
    ticket.Title,
    creator.FullEnName AS CreatedByEmployee
FROM dbo.Tickets AS ticket
LEFT JOIN dbo.Employees AS creator
    ON creator.Id = ticket.CreatedByEmployeeId;


-- Full Ticket details

SELECT
    t.TicketNumber, -- Ticket number
    t.Title, -- Ticket title
    t.TicketDescription, -- Ticket description

    category.CategoryName     AS Category,
    status.StatusName         AS TicketStatus,
    priority.PriorityName     AS Priority,

    creator.FullEnName        AS CreatedBy,
    assignee.FullEnName       AS AssignedTo,

    t.CreatedAt,
    EmployeeDueDate,
    AdminDueDate,
    t.UpdatedAt,
    t.CompletedAt,

    t.IsOverdue,
    t.IsActive

FROM dbo.Tickets AS t

LEFT JOIN dbo.TicketCategories AS category
    ON category.Id = t.CategoryId

LEFT JOIN dbo.TicketStatuses AS status
    ON status.Id = t.StatusId

LEFT JOIN dbo.TicketPriorities AS priority
    ON priority.Id = t.PriorityId

LEFT JOIN dbo.Employees AS creator
    ON creator.Id = t.CreatedByEmployeeId

LEFT JOIN dbo.Employees AS assignee
    ON assignee.Id = t.AssignedToEmployeeId;



-- EffectiveDue
SELECT
    t.TicketNumber,
    t.Title,
    s.StatusName,
    p.PriorityName,
    creator.FullEnName AS CreatedBy,
    assignee.FullEnName AS AssignedTo,
    COALESCE(t.AdminDueDate, t.EmployeeDueDate) AS EffectiveDue
FROM dbo.Tickets AS t
LEFT JOIN dbo.TicketStatuses AS s
    ON s.Id = t.StatusId
LEFT JOIN dbo.TicketPriorities AS p
    ON p.Id = t.PriorityId
LEFT JOIN dbo.Employees AS creator
    ON creator.Id = t.CreatedByEmployeeId
LEFT JOIN dbo.Employees AS assignee
    ON assignee.Id = t.AssignedToEmployeeId;



-- Ticket counts grouped by ticket status
SELECT
    s.StatusName,
    COUNT(*) AS TicketCount
FROM dbo.Tickets AS t
LEFT JOIN dbo.TicketStatuses AS s
    ON s.Id = t.StatusId
WHERE t.IsDeleted = 0
GROUP BY s.StatusName
ORDER BY TicketCount DESC;


-- Ticket per status
SELECT
    s.StatusName,
    COUNT(t.Id) AS TicketCount
FROM dbo.TicketStatuses AS s
LEFT JOIN dbo.Tickets AS t
    ON t.StatusId = s.Id
    AND t.IsDeleted = 0
GROUP BY s.StatusName, s.Id
ORDER BY TicketCount DESC;


-- Priority brakdown
SELECT
    p.PriorityName,
    COUNT(t.Id) AS TicketCount
FROM dbo.TicketPriorities p
LEFT JOIN dbo.Tickets t
    ON t.PriorityId = p.Id
    AND t.IsDeleted = 0
GROUP BY p.PriorityName, p.Id;


-- Category breakdown
SELECT
    c.CategoryName,
    COUNT(t.Id) AS TicketCount
FROM dbo.TicketCategories c
LEFT JOIN dbo.Tickets t
    ON t.CategoryId = c.Id
    AND t.IsDeleted = 0
GROUP BY c.CategoryName, c.Id;

-- Ticket per employee (Created by)
SELECT
    e.FullEnName AS CreatedBy,
    COUNT(t.Id) AS TicketCount
FROM dbo.Employees e
LEFT JOIN dbo.Tickets t
    ON t.CreatedByEmployeeId = e.Id
    AND t.IsDeleted = 0
GROUP BY e.FullEnName, e.Id;

-- Tickets per assignee (Support workload)
SELECT
    e.FullEnName AS AssignedTo,
    COUNT(t.Id) AS TicketCount
FROM dbo.Employees e
LEFT JOIN dbo.Tickets t
    ON t.AssignedToEmployeeId = e.Id
    AND t.IsDeleted = 0
GROUP BY e.FullEnName, e.Id;

-- Department workload
SELECT
    d.DepartmentName,
    COUNT(t.Id) AS TicketCount
FROM dbo.Departments d
LEFT JOIN dbo.Employees e
    ON e.DepartmentId = d.Id
LEFT JOIN dbo.Tickets t
    ON t.CreatedByEmployeeId = e.Id
    AND t.IsDeleted = 0
GROUP BY d.DepartmentName, d.Id;

-- Monthly ticket trends
SELECT
    YEAR(t.CreatedAt) AS Year,
    MONTH(t.CreatedAt) AS Month,
    COUNT(*) AS TicketCount
FROM dbo.Tickets t
WHERE t.IsDeleted = 0
GROUP BY YEAR(t.CreatedAt), MONTH(t.CreatedAt)
ORDER BY Year, Month;

-- Aging tickets (how long tickets stay open)
SELECT
    t.TicketNumber,
    t.Title,
    DATEDIFF(DAY, t.CreatedAt, SYSDATETIME()) AS AgeInDays,
    s.StatusName
FROM dbo.Tickets t
LEFT JOIN dbo.TicketStatuses s
    ON s.Id = t.StatusId
WHERE t.IsDeleted = 0
ORDER BY AgeInDays DESC;


-- SLA breach risk (almost overdue tickets)
SELECT
    t.TicketNumber,
    t.Title,
    COALESCE(t.AdminDueDate, t.EmployeeDueDate) AS EffectiveDueDate,
    DATEDIFF(HOUR, SYSDATETIME(), COALESCE(t.AdminDueDate, t.EmployeeDueDate)) AS HoursLeft
FROM dbo.Tickets t
WHERE
    t.CompletedAt IS NULL
    AND DATEDIFF(HOUR, SYSDATETIME(), COALESCE(t.AdminDueDate, t.EmployeeDueDate)) BETWEEN 0 AND 24
    AND t.IsDeleted = 0;


-- Ticket inflow trend (daily)
SELECT
    CAST(t.CreatedAt AS DATE) AS TicketDate,
    COUNT(*) AS TicketCount
FROM dbo.Tickets t
WHERE t.IsDeleted = 0
GROUP BY CAST(t.CreatedAt AS DATE)
ORDER BY TicketDate DESC;


-- Workload distribution (balanced teams check)
SELECT
    e.FullEnName,
    COUNT(t.Id) AS ActiveTickets
FROM dbo.Employees e
LEFT JOIN dbo.Tickets t
    ON t.AssignedToEmployeeId = e.Id
    AND t.CompletedAt IS NULL
    AND t.IsDeleted = 0
GROUP BY e.FullEnName, e.Id
ORDER BY ActiveTickets DESC;


-- Reassignment frequency (unstable tickets)
SELECT
    t.TicketNumber,
    t.Title,
    COUNT(*) AS AssignmentChanges
FROM dbo.Tickets t
WHERE t.IsDeleted = 0
GROUP BY t.TicketNumber, t.Title
HAVING COUNT(t.AssignedToEmployeeId) > 1;


-- Ticket funnel (system health view)
SELECT
    s.StatusName,
    COUNT(t.Id) AS Count
FROM dbo.TicketStatuses s
LEFT JOIN dbo.Tickets t
    ON t.StatusId = s.Id
    AND t.IsDeleted = 0
GROUP BY s.StatusName, s.Id
ORDER BY Count DESC;


-- “Stale tickets” (no update for long time)

SELECT
    t.TicketNumber,
    t.Title,
    DATEDIFF(DAY, t.UpdatedAt, SYSDATETIME()) AS DaysSinceUpdate
FROM dbo.Tickets t
WHERE
    t.CompletedAt IS NULL
    AND DATEDIFF(DAY, t.UpdatedAt, SYSDATETIME()) > 3
    AND t.IsDeleted = 0
ORDER BY DaysSinceUpdate DESC;


-- Ticket lifecycle performance (avg resolution time)
SELECT
    AVG(DATEDIFF(HOUR, CreatedAt, CompletedAt)) AS AvgResolutionHours
FROM dbo.Tickets
WHERE CompletedAt IS NOT NULL
AND IsDeleted = 0;


-- Employee productivity (closed tickets)
SELECT
    e.FullEnName,
    COUNT(t.Id) AS ClosedTickets
FROM dbo.Employees e
LEFT JOIN dbo.Tickets t
    ON t.AssignedToEmployeeId = e.Id
WHERE t.StatusId = 3 -- Closed
AND t.IsDeleted = 0
GROUP BY e.FullEnName, e.Id
ORDER BY ClosedTickets DESC;


-- Example SQL-style combined view
SELECT
    e.FullEnName,

    COUNT(t.Id) AS TotalAssigned,

    SUM(CASE WHEN t.StatusId = 3 THEN 1 ELSE 0 END) AS ClosedTickets,

    AVG(DATEDIFF(HOUR, t.CreatedAt, t.CompletedAt)) AS AvgResolutionHours,

    SUM(CASE
            WHEN t.CompletedAt <= COALESCE(t.AdminDueDate, t.EmployeeDueDate)
            THEN 1 ELSE 0
        END) AS SLA_CompliantTickets

FROM dbo.Employees e
LEFT JOIN dbo.Tickets t
    ON t.AssignedToEmployeeId = e.Id
    AND t.IsDeleted = 0
GROUP BY e.FullEnName, e.Id;


-- using username
DELETE ur
FROM dbo.UserRoles ur
INNER JOIN dbo.Users u
    ON u.Id = ur.UserId
INNER JOIN dbo.Roles r
    ON r.Id = ur.RoleId
WHERE
    u.Username = 'Sara.Hassan'
    AND r.RoleName = 'Support';







