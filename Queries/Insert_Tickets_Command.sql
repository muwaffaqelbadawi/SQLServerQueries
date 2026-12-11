

-- Count open tickets

  DECLARE @StatusId UNIQUEIDENTIFIER = '3ADAD8B2-82C8-4602-A3C7-90DC7E231A45';

  SELECT COUNT(*) AS OpenTicketsCount
  FROM [HelpDeskDB].[Business].[Tickets]
  WHERE StatusId = @StatusId;









/*


-- Create a ticket by a certain user using their employee code

DECLARE @EmployeeCode NVARCHAR(50) = 'EMP002';

INSERT INTO dbo.Tickets
(
    -- TicketNumber,

    Title,
    TicketDescription,
    CategoryId,
    StatusId,
    PriorityId,
    CreatedByEmployeeId,
    CreatedAt,
    EmployeeDueDate,
    IsActive,
    IsDeleted
)
SELECT
    -- CONCAT('TCK-', FORMAT(GETDATE(), 'yyyyMMddHHmmss')), -- automatic generation
    'System Issue',
    'User reported a system issue',
    1,
    1,
    2,
    e.Id,
    SYSDATETIME(),
    1,
    0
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









-- Update Tickets with DueDate

UPDATE ticket
SET
    ticket.AssignedToEmployeeId = supportEmployee.Id,
    ticket.UpdatedByEmployeeId  = adminEmployee.Id,
    ticket.UpdatedAt            = SYSDATETIME(),
    ticket.AdminDueDate         = '2026-04-29 17:00:00',
    ticket.StatusId             = 2
FROM dbo.Tickets AS ticket
INNER JOIN dbo.Employees AS adminEmployee
    ON adminEmployee.EmployeeCode = 'EMP003'
INNER JOIN dbo.Employees AS supportEmployee
    ON supportEmployee.EmployeeCode = 'EMP001'
WHERE ticket.TicketNumber = 1000;

*/
