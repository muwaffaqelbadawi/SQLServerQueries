

-- Meeting_JOIN_Queries




-- 1- Who attended the meeting?
DECLARE @MeetingId INT = 1;

SELECT
    m.Id AS MeetingId,
    m.Title,
    e.Id AS EmployeeId,
    e.FullEnName
FROM Meetings m
INNER JOIN MeetingParticipants mp
    ON mp.MeetingId = m.Id
INNER JOIN Employees e
    ON e.Id = mp.EmployeeId
WHERE m.Id = @MeetingId;



-- 2- Who’s absent from the meeting?
DECLARE @ProjectId INT = 1;

SELECT
    e.Id,
    e.FullEnName
FROM ProjectMembers pm
INNER JOIN Employees e
    ON e.Id = pm.EmployeeId
WHERE pm.ProjectId = @ProjectId
AND NOT EXISTS (
    SELECT 1
    FROM MeetingParticipants mp
    WHERE mp.MeetingId = @MeetingId
      AND mp.EmployeeId = e.Id
);


-- 3- What project is this meeting about?

SELECT
    m.Id AS MeetingId,
    m.Title,
    p.Id AS ProjectId,
    p.ProjectName AS ProjectName
FROM Meetings m
INNER JOIN Projects p
    ON p.Id = m.ProjectId
WHERE m.Id = @MeetingId;





-- 4- Who are the project members?
-- DECLARE @ProjectId INT = 1;

SELECT
    p.Id AS ProjectId,
    e.Id AS EmployeeId,
    e.FullEnName,
    pr.RoleName
FROM Projects p
INNER JOIN ProjectMembers pm
    ON pm.ProjectId = p.Id
INNER JOIN Employees e
    ON e.Id = pm.EmployeeId
LEFT JOIN ProjectRoles pr
    ON pr.Id = pm.RoleId
WHERE p.Id = @ProjectId;





-- 5- What are the project tasks?
-- DECLARE @ProjectId INT = 1;

SELECT
    t.Id,
    t.Title,
    t.StatusId,
    t.PriorityId,
    t.DueDate
FROM Tasks t
WHERE t.ProjectId = @ProjectId;


-- 6- What tasks are assigned to each member?
-- DECLARE @ProjectId INT = 1;

SELECT
    e.Id AS EmployeeId,
    e.FullEnName,
    t.Id AS TaskId,
    t.Title,
    t.StatusId
FROM dbo.TaskAssignments ta
INNER JOIN Employees e
    ON e.Id = ta.EmployeeId
INNER JOIN Tasks t
    ON t.Id = ta.TaskId
WHERE t.ProjectId = @ProjectId
ORDER BY e.FullEnName;


-- 7- Tasks per employee (grouped view)
-- DECLARE @ProjectId INT = 1;

SELECT
    e.FullEnName,
    COUNT(t.Id) AS TotalTasks
FROM TaskAssignments ta
INNER JOIN Employees e
    ON e.Id = ta.EmployeeId
INNER JOIN Tasks t
    ON t.Id = ta.TaskId
WHERE t.ProjectId = @ProjectId
GROUP BY e.FullEnName;


-- 8- Full Meeting Overview (Power Query)
-- DECLARE @MeetingId INT = 1;

SELECT
    m.Title AS MeetingTitle,
    p.ProjectName,
    e.FullEnName AS ParticipantName
FROM Meetings m
INNER JOIN Projects p
    ON p.Id = m.ProjectId
LEFT JOIN MeetingParticipants mp
    ON mp.MeetingId = m.Id
LEFT JOIN Employees e
    ON e.Id = mp.EmployeeId
WHERE m.Id = @MeetingId;




-- 9- Who has tasks AND attended the meeting?
-- DECLARE @MeetingId INT = 1;

SELECT DISTINCT
    e.Id,
    e.FullEnName
FROM Employees e
INNER JOIN TaskAssignments ta
    ON ta.EmployeeId = e.Id
INNER JOIN Tasks t
    ON t.Id = ta.TaskId
INNER JOIN MeetingParticipants mp
    ON mp.EmployeeId = e.Id
WHERE t.ProjectId = @ProjectId
AND mp.MeetingId = @MeetingId;




-- 10- Employees assigned tasks but missed the meeting
-- DECLARE @MeetingId INT = 1;

SELECT DISTINCT
    e.Id,
    e.FullEnName
FROM Employees e
INNER JOIN dbo.TaskAssignments ta
    ON ta.EmployeeId = e.Id
INNER JOIN Tasks t
    ON t.Id = ta.TaskId
WHERE t.ProjectId = @ProjectId
AND NOT EXISTS (
    SELECT 1
    FROM MeetingParticipants mp
    WHERE mp.MeetingId = @MeetingId
      AND mp.EmployeeId = e.Id
);


