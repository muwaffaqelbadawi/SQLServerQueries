

-- Ticket History Table

-- Transaction / audit table

-- Detailed tabled about Tickets



-- /*

CREATE TABLE [dbo].[TicketHistory] (

                    -- Primary key
    Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWSEQUENTIALID(),



    -- TicketId
    TicketId UNIQUEIDENTIFIER NOT NULL,


    -- ActionById
    ActionById UNIQUEIDENTIFIER NOT NULL,

    -- ActionTypeId
    ActionTypeId INT NOT NULL,

    -- OldValue
    OldValue NVARCHAR(MAX) NOT NULL,
    
    -- NewValue
    NewValue NVARCHAR(MAX) NOT NULL,

    -- ActionDate
    ActionDate DATETIME2(3) NOT NULL DEFAULT GETUTCDATE(),

    -- OldStatusId
    OldStatusId INT NULL,
    
    -- NewStatusId
    NewStatusId INT NULL,

    -- Notes
    Notes NVARCHAR(1000) NULL,

    -- IsSystemAction
    IsSystemAction BIT NOT NULL DEFAULT 0,



                    -- This table Foreign keys

    -- TicketHistory (Tickets)
    CONSTRAINT FK_TicketHistory_TicketId_Tickets
    FOREIGN KEY (TicketId)
    REFERENCES [dbo].[Tickets](Id),

    -- ActionById (Users)
    CONSTRAINT FK_TicketHistory_ActionById_Users
    FOREIGN KEY (ActionById)
    REFERENCES [dbo].[Users](Id),

    -- ActionTypeId (TicketActionTypes)
    CONSTRAINT FK_TicketHistory_ActionTypeId_TicketActionTypes
    FOREIGN KEY (ActionTypeId)
    REFERENCES [dbo].[TicketActionTypes](Id),

    -- OldStatusId (TicketStatuses)
    CONSTRAINT FK_TicketHistory_OldStatusId_TicketStatuses
    FOREIGN KEY (OldStatusId)
    REFERENCES [dbo].[TicketStatuses](Id),

    -- NewStatusId (TicketStatuses)
    CONSTRAINT FK_TicketHistory_NewStatusId_TicketStatuses
    FOREIGN KEY (NewStatusId)
    REFERENCES [dbo].[TicketStatuses](Id),




                    -- Check constraints --

    CONSTRAINT CK_TicketHistory_StatusChanged
    CHECK (
            OldStatusId IS NULL
            OR NewStatusId IS NULL
            OR OldStatusId <> NewStatusId
          )
);

-- */





/*

-- TicketId Index
CREATE NONCLUSTERED INDEX IX_TicketHistory_TicketId
ON [dbo].[TicketHistory](TicketId);

-- TicketCommentId Index
CREATE NONCLUSTERED INDEX IX_TicketHistory_CommentId
ON [dbo].[TicketHistory](CommentId);

-- ActionById Index
CREATE NONCLUSTERED INDEX IX_TicketHistory_ActionById
ON [dbo].[TicketHistory](ActionById);

-- ActionDate Index
CREATE NONCLUSTERED INDEX IX_TicketHistory_ActionDate
ON [dbo].[TicketHistory](ActionDate);

*/






/*

ALTER TABLE [dbo].[TicketHistory]
ADD
    CONSTRAINT TicketHistory_CommentId_TicketComments
    FOREIGN KEY (CommentId)
    REFERENCES [dbo].[TicketComments](Id)

*/




-- Drop this table
-- DROP TABLE [dbo].[TicketHistory]






