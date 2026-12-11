

-- TicketComments JOIN


DECLARE @TicketNumber BIGINT = 1000;
DECLARE @TicketId UNIQUEIDENTIFIER;

DECLARE @Username NVARCHAR(100) = 'ahmed.ali';
DECLARE @UserId UNIQUEIDENTIFIER;

SELECT
    @TicketId = Id
FROM dbo.Tickets
WHERE TicketNumber = @TicketNumber;

SELECT
    @UserId = Id
FROM dbo.Users
WHERE Username = @Username;

-- Validation
IF @TicketId IS NULL
BEGIN
    PRINT 'Ticket not found.';
    RETURN;
END

IF @UserId IS NULL
BEGIN
    PRINT 'User not found.';
    RETURN;
END




-- Easy for Signal-R

SELECT
    tc.Content,
    u.Username,
    r.RoleName,
    tc.CreatedAt
FROM dbo.TicketComments tc
INNER JOIN dbo.Users u
    ON u.Id = tc.CreatedById
INNER JOIN dbo.UserRoles ur
    ON ur.UserId = u.Id
INNER JOIN dbo.Roles r
    ON r.Id = ur.RoleId
WHERE tc.TicketId = @TicketId
ORDER BY tc.CreatedAt;







