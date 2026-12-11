

-- TicketComments


-- /*

CREATE TABLE [dbo].[TicketComments] (
    
                    -- Primary key --
    Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWSEQUENTIALID(),


                   
    -- TicketId (Tickets)
    TicketId UNIQUEIDENTIFIER NOT NULL,

    -- Content 
    Content NVARCHAR(MAX) NOT NULL,

    -- CreatedById (Users)
    CreatedById UNIQUEIDENTIFIER NOT NULL,
                    
    -- CreatedAt (time UTC)
    CreatedAt DATETIME2(3) NOT NULL DEFAULT GETUTCDATE(),

    -- UpdatedById
    UpdatedById UNIQUEIDENTIFIER NULL,

    -- UpdatedAt
    UpdatedAt DATETIME2(3) NULL,

    -- Is Deleted (comment)
    IsDeleted BIT NOT NULL DEFAULT 0,

    -- DeletedById
    DeletedById UNIQUEIDENTIFIER NULL,
    
    -- DeletedAt
    DeletedAt DATETIME2(3) NULL,



                    -- This table Foreign Keys References --

    -- TicketId (Tickets)
    CONSTRAINT FK_TicketComments_TicketId_Tickets
    FOREIGN KEY (TicketId)
    REFERENCES [dbo].[Tickets](Id),

    -- CreatedById (Users)
    CONSTRAINT FK_TicketComments_CreatedById_Users
    FOREIGN KEY (CreatedById)
    REFERENCES [dbo].[Users](Id),

    -- UpdatedById (Users)
    CONSTRAINT FK_TicketComments_UpdatedById_Users
    FOREIGN KEY (UpdatedById)
    REFERENCES [dbo].[Users](Id),

    -- DeletedById (Users)
    CONSTRAINT FK_TicketComments_DeletedById_Users
    FOREIGN KEY (DeletedById)
    REFERENCES [dbo].[Users](Id),


    CONSTRAINT CK_TicketComments_Content_NotEmpty
    CHECK (LEN(LTRIM(RTRIM(Content))) > 0),

    CONSTRAINT CK_TicketComments_DeleteConsistency
    CHECK (
    (IsDeleted = 0 AND DeletedById IS NULL AND DeletedAt IS NULL)
    OR
    (IsDeleted = 1 AND DeletedById IS NOT NULL AND DeletedAt IS NOT NULL)
    ),

    CHECK (
    (UpdatedById IS NULL AND UpdatedAt IS NULL)
    OR
    (UpdatedById IS NOT NULL AND UpdatedAt IS NOT NULL)
    )


);

-- */






/*

-- Set the comment seed data for the first ticket #1000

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

INSERT INTO dbo.TicketComments
(
    TicketId,
    Content,
    CreatedById,
    CreatedAt,
    DeletedById,
    DeletedAt,
    IsDeleted
)
VALUES
(
    @TicketId,
    N'I am unable to access the ERP attendance module since this morning.',
    @UserId,
    DATEADD(HOUR, -12, GETDATE()),
    NULL,
    NULL,
    0
),
(
    @TicketId,
    N'The issue has been acknowledged. We are currently investigating the authentication service.',
    @UserId,
    DATEADD(HOUR, -11, GETDATE()),
    NULL,
    NULL,
    0
),
(
    @TicketId,
    N'I also tried resetting the password, but the problem still exists.',
    @UserId,
    DATEADD(HOUR, -10, GETDATE()),
    NULL,
    NULL,
    0
),
(
    @TicketId,
    N'We identified a synchronization issue between the identity provider and the ERP system.',
    @UserId,
    DATEADD(HOUR, -8, GETDATE()),
    NULL,
    NULL,
    0
),
(
    @TicketId,
    N'The issue has been resolved. Please clear your browser cache and try again.',
    @UserId,
    DATEADD(HOUR, -6, GETDATE()),
    NULL,
    NULL,
    0
),
(
    @TicketId,
    N'Confirmed. The attendance module is now working correctly.',
    @UserId,
    DATEADD(HOUR, -5, GETDATE()),
    NULL,
    NULL,
    0
);

*/








-- Drop this table
-- DROP TABLE [dbo].[TicketComments]


