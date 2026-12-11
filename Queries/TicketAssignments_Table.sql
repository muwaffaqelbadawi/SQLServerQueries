

-- TicketAssignments table



-- /*

CREATE TABLE [dbo].[TicketAssignments] (

                    -- Primary Key --
    Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWSEQUENTIALID(),





    -- TicketId (Ticket)
    TicketId UNIQUEIDENTIFIER NOT NULL,

    -- AssignedToUserId (User)
    AssignedToUserId UNIQUEIDENTIFIER NOT NULL,

    -- AssignedByUserId (User)
    AssignedByUserId UNIQUEIDENTIFIER NOT NULL,

    -- AssignedAt (Time UTC)
    AssignedAt DATETIME2(3) NOT NULL DEFAULT GETUTCDATE(),





                        -- This table Forein Keys References --

    -- TicketId (Ticket)
    CONSTRAINT FK_TicketAssignments_TicketId_Tickets
    FOREIGN KEY (TicketId)
    REFERENCES [dbo].[Tickets](Id),


    -- AssignedToUserId (User)
    CONSTRAINT FK_TicketAssignments_AssignedToUserId_Users 
    FOREIGN KEY (AssignedToUserId)
    REFERENCES [dbo].[Users](Id),


    -- AssignedByUserId (User)
    CONSTRAINT FK_TicketAssignments_AssignedByUserId_Users 
    FOREIGN KEY (AssignedByUserId)
    REFERENCES [dbo].[Users](Id)
);

-- */





-- Drop this table
-- DROP TABLE [dbo].[TicketAssignments]

