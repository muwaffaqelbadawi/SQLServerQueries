

-- Employee recipient query
DECLARE @TicketNumber BIGINT = 1000;

SELECT CreatedByEmployeeId
FROM Tickets
WHERE TicketNumber = @TicketNumber;







-- Admin recipient query
-- DECLARE @TicketNumber BIGINT = 1000;

SELECT DISTINCT ur.UserId
FROM UserRoles ur
INNER JOIN Roles r ON r.Id = ur.RoleId
INNER JOIN Users u ON u.Id = ur.UserId
INNER JOIN Employees e ON e.Id = u.EmployeeId
WHERE r.RoleName = 'Admin'
AND e.DepartmentId =
(
    SELECT DepartmentId
    FROM Tickets
    WHERE TicketNumber = @TicketNumber
);









-- User Notification Inbox Query - for the login user
-- DECLARE @UserCode NVARCHAR(20) = 'USR001';

SELECT
    nd.Id AS DeliveryId,
    n.Id AS NotificationId,
    nt.NotificationName,
    nc.ChannelName,
    n.Title,
    n.Message,
    nd.IsRead,
    nd.ReadAt,
    nd.SentAt,
    n.CreatedAt
FROM dbo.NotificationDeliveries nd
INNER JOIN dbo.Notifications n
    ON n.Id = nd.NotificationId
INNER JOIN dbo.NotificationTypes nt
    ON nt.Id = n.NotificationTypeId
INNER JOIN dbo.NotificationChannels nc
    ON nc.Id = nd.ChannelId
INNER JOIN dbo.Users u
    ON u.Id = nd.UserId
WHERE u.UserCode = @UserCode
ORDER BY n.CreatedAt DESC;







-- Unread Notification Count
DECLARE @UserCode NVARCHAR(20) = 'USR001';

SELECT COUNT(*) AS UnreadCount
FROM dbo.NotificationDeliveries nd
INNER JOIN dbo.Users u
    ON u.Id = nd.UserId
WHERE u.UserCode = @UserCode
AND nd.IsRead = 0;











-- Safer debugging version
SELECT
    nd.Id,
    n.Id AS NotificationId,
    nt.NotificationName,
    nc.ChannelName,
    u.UserCode
FROM dbo.NotificationDeliveries nd
LEFT JOIN dbo.Notifications n
    ON n.Id = nd.NotificationId
LEFT JOIN dbo.NotificationTypes nt
    ON nt.Id = n.NotificationTypeId
LEFT JOIN dbo.NotificationChannels nc
    ON nc.Id = nd.ChannelId
LEFT JOIN dbo.Users u
    ON u.Id = nd.UserId
WHERE u.UserCode = 'USR001';






-- Admin Department Notifications
DECLARE @DepartmentId INT = 2;

SELECT
    n.Id AS NotificationId,
    n.Title,
    n.Message,
    nt.NotificationName,
    e.FullEnName AS RecipientName,
    d.ChannelId,
    nc.ChannelName,
    d.IsRead,
    n.CreatedAt
FROM dbo.NotificationDeliveries d
INNER JOIN dbo.Notifications n
    ON n.Id = d.NotificationId
INNER JOIN dbo.NotificationTypes nt
    ON nt.Id = n.NotificationTypeId
INNER JOIN dbo.NotificationChannels nc
    ON nc.Id = d.ChannelId
INNER JOIN dbo.Users u
    ON u.Id = d.UserId
INNER JOIN dbo.Employees e
    ON e.Id = u.EmployeeId
WHERE e.DepartmentId = @DepartmentId
ORDER BY n.CreatedAt DESC;









-- Notification with Creator Info

DECLARE @NotificationId INT = 1;

SELECT
    n.Id,
    n.Title,
    n.Message,

    -- nt.Id AS NotificationTypeId,
    nt.NotificationName,
    nt.SortOrder,

    e.FullEnName AS CreatedBy,
    n.CreatedAt
FROM dbo.Notifications n
INNER JOIN dbo.NotificationTypes nt
    ON nt.Id = n.NotificationTypeId
LEFT JOIN dbo.Users u
    ON u.Id = n.CreatedByUserId
LEFT JOIN dbo.Employees e
    ON e.Id = u.EmployeeId
WHERE n.Id = @NotificationId;





