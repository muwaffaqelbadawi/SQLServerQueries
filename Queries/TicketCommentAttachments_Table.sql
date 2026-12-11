

-- TicketCommentAttachments table

-- /*

CREATE TABLE [dbo].[TicketCommentAttachments] (

                    -- Primary key
    Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWSEQUENTIALID(),


    -- CommentId
    CommentId UNIQUEIDENTIFIER NOT NULL,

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
    UploadedById UNIQUEIDENTIFIER NULL,

    -- UploadedAt
    UploadedAt DATETIME2(3) NULL,

    -- DeletedById
    DeletedById UNIQUEIDENTIFIER NULL,

    -- DeletedAt
    DeletedAt DATETIME2(3) NULL,

    -- Is Deleted
    IsDeleted BIT NOT NULL DEFAULT 0,



/*

                    -- This table Foreign Keys Referencies --

    -- TicketCommentId (comment)
    CONSTRAINT FK_CommentAttachments_CommentId_TicketComments
    FOREIGN KEY (CommentId)
    REFERENCES [dbo].[TicketComments](Id)
    ON DELETE NO ACTION,


    -- UploadedBy (user)
    CONSTRAINT FK_CommentAttachments_UploadedBy_Users
    FOREIGN KEY (UploadedBy)
    REFERENCES [dbo].[Users](Id)
    ON DELETE NO ACTION

*/



);

-- */



    -- CommentId Index in this table (from TicketComments table)
    -- CREATE INDEX IX_CommentAttachments_CommentId
    -- ON [dbo].[TicketCommentAttachments](CommentId);

    
    -- UploadedBy Index in this table (from User table)
    -- CREATE INDEX IX_CommentAttachments_UploadedBy 
    -- ON [dbo].[TicketCommentAttachments](UploadedBy);



/*

DECLARE @CommentId UNIQUEIDENTIFIER;

DECLARE @Username NVARCHAR(100) = 'ahmed.ali';
DECLARE @UserId UNIQUEIDENTIFIER;


SELECT TOP 1
    @CommentId = Id
FROM dbo.TicketComments;

SELECT
    @UserId = Id
FROM dbo.Users
WHERE Username = @Username;


INSERT INTO [dbo].[TicketCommentAttachments]
(
    CommentId,
    FileName,
    FileType,
    FileSize,
    FilePath,
    IsPrivate,
    UploadedById, -- User.id
    UploadedAt,
    DeletedById, -- User.id
    DeletedAt,
    IsDeleted
)
VALUES
(
    @CommentId,
    N'error_screenshot.png',
    N'image/png',
    245760,
    N'/uploads/tickets/2026/05/error_screenshot.png',
    1,
    @UserId,
    DATEADD(SECOND, 0, SYSUTCDATETIME()),
    NULL,
    NULL,
    0
),
(
    @CommentId,
    N'system_logs.pdf',
    N'application/pdf',
    1048576,
    N'/uploads/tickets/2026/05/system_logs.pdf',
    1,
    @UserId,
    DATEADD(SECOND, 5, SYSUTCDATETIME()),
    NULL,
    NULL,
    0
);

*/







-- Drop this table
-- DROP TABLE [dbo].[TicketCommentAttachments]



