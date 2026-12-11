

-- Ticket Attachments Table


-- This attachement is linked to ticket

-- /*

CREATE TABLE [dbo].[TicketAttachments] (

                    -- Primary key
    Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWSEQUENTIALID(),


    -- TicketId
    TicketId UNIQUEIDENTIFIER NOT NULL,

    -- FileName
    FileName NVARCHAR(100) NOT NULL,

    -- StoredFileName
    StoredFileName NVARCHAR(255) NULL,

    -- FileType
    FileType NVARCHAR(100) NOT NULL, -- PDF, Docx, Excel

    -- FileSize
    FileSize BIGINT NOT NULL, -- KB

    -- FilePath
    FilePath NVARCHAR(250) NOT NULL,

    -- IsPrivate
    IsPrivate BIT NOT NULL DEFAULT 1,

    -- UploadedById
    UploadedBy UNIQUEIDENTIFIER NOT NULL,

    -- UploadedAt
    UploadedAt DATETIME2(3) NULL,

     -- DeletedById
    DeletedById UNIQUEIDENTIFIER NULL,

    -- DeletedAt
    DeletedAt DATETIME2(3) NULL,

    -- IsDeleted
    IsDeleted BIT NOT NULL DEFAULT 0,




                    -- This table Foreign Keys Referencies --

    -- TicketId (ticket)
    CONSTRAINT FK_TicketAttachments_TicketId_Tickets
    FOREIGN KEY (TicketId)
    REFERENCES [dbo].[Tickets](Id)
    ON DELETE CASCADE,
   
    -- UploadedBy (user)
    CONSTRAINT FK_TicketAttachments_UploadedBy_Users
    FOREIGN KEY (UploadedBy)
    REFERENCES [dbo].[Users](Id)
    ON DELETE NO ACTION
);

-- */


    -- TicketId Index
    -- CREATE INDEX IX_TicketAttachments_TicketId
    -- ON [dbo].[TicketAttachments](TicketId);

    -- UploadedBy Index
    -- CREATE INDEX IX_TicketAttachments_UploadedBy 
    -- ON [dbo].[TicketAttachments](UploadedBy);
    
    



/*

-- seed data for the TicketAttachments table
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

INSERT INTO dbo.TicketAttachments
(
    TicketId,
    FileName,
    StoredFileName,
    FileType,
    FileSize,
    FilePath,
    IsPrivate,
    UploadedById,
    UploadedAt,
    DeletedById,
    DeletedAt,
    IsDeleted
)
VALUES
(
    @TicketId,
    N'network_error_screenshot.png',
    N'7f83a8c2-1a4b-41b1-9a3f-100000000001.png',
    N'image/png',
    348160,
    N'/uploads/tickets/2026/05/7f83a8c2-1a4b-41b1-9a3f-100000000001.png',
    1,
    @UserId,
    DATEADD(MINUTE, -25, SYSUTCDATETIME()),
    NULL,
    NULL,
    0
),
(
    @TicketId,
    N'application_logs.zip',
    N'9c72d4f1-2f7a-4d90-b4d1-100000000002.zip',
    N'application/zip',
    5242880,
    N'/uploads/tickets/2026/05/9c72d4f1-2f7a-4d90-b4d1-100000000002.zip',
    1,
    @UserId,
    DATEADD(MINUTE, -18, SYSUTCDATETIME()),
    NULL,
    NULL,
    0
),
(
    @TicketId,
    N'erp_exception_trace.txt',
    N'5a1d8e77-3b11-45c9-8f22-100000000003.txt',
    N'text/plain',
    16384,
    N'/uploads/tickets/2026/05/5a1d8e77-3b11-45c9-8f22-100000000003.txt',
    0,
    @UserId,
    DATEADD(MINUTE, -10, SYSUTCDATETIME()),
    NULL,
    NULL,
    0
);

*/


    -- Drop this table
    -- DROP TABLE [dbo].[TicketAttachments]



