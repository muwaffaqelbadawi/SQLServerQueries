

-- Tickets Table




-- /*

CREATE TABLE [dbo].[Tickets] (


                    -- Primary key --
    Id UNIQUEIDENTIFIER PRIMARY KEY NOT NULL DEFAULT NEWSEQUENTIALID(),



    -- TicketNumber
    TicketNumber BIGINT IDENTITY(1000,1) UNIQUE,

    -- Title
    Title NVARCHAR(200) NOT NULL,

    -- Subject
    Subject NVARCHAR(MAX),

     -- CategoryId (TicketCategories)
    CategoryId INT NULL,

    -- StatusId (TicketStatuses)
    StatusId INT NOT NULL,

    -- PriorityId (TicketPriorities)
    PriorityId INT NOT NULL,

    -- CreatedByEmployeeId (Employee)
    CreatedByEmployeeId UNIQUEIDENTIFIER NOT NULL,

    -- CreatedAt (Time UTC)
    CreatedAt DATETIME2(3) NOT NULL DEFAULT GETUTCDATE(),
    
     -- AssignedToEmployeeId (Employee)
    AssignedToEmployeeId UNIQUEIDENTIFIER NULL,

    -- UpdatedByEmployeeId (Employee)
    UpdatedByEmployeeId UNIQUEIDENTIFIER NULL,

    -- UpdatedAt (time UTC)
    UpdatedAt DATETIME2(3) NULL,

    -- CompletedAt (after the support is done)
    CompletedAt DATETIME2(3) NULL,

    -- DueDate (Determined by the user)
    DueDate DATE NULL,

    -- IsOverdue
    IsOverdue BIT NOT NULL DEFAULT 0,

    -- IsDeleted
    IsDeleted BIT NOT NULL DEFAULT 0,


    RowVersion ROWVERSION NOT NULL,



                    -- This table Foreign Keys References --

    -- CategoryId (TicketCategory)
    CONSTRAINT FK_Tickets_CategoryId_TicketCategories
    FOREIGN KEY (CategoryId)
    REFERENCES [dbo].[TicketCategories](Id),

    -- statusId (TicketStatus)
    CONSTRAINT FK_Tickets_StatusId_TicketStatuses
    FOREIGN KEY (StatusId)
    REFERENCES [dbo].[TicketStatuses](Id),

    -- priorityId (TicketPriority)
    CONSTRAINT FK_Tickets_PriorityId_TicketPriorities
    FOREIGN KEY (PriorityId)
    REFERENCES [dbo].[TicketPriorities](Id),

    -- CreatedByEmployeeId
    CONSTRAINT FK_Tickets_CreatedById_Users
    FOREIGN KEY (CreatedByEmployeeId)
    REFERENCES [dbo].[Users](Id),
    
    -- AssignedToId (users)
    CONSTRAINT FK_Tickets_AssignedToId_Users
    FOREIGN KEY (AssignedToEmployeeId)
    REFERENCES [dbo].[Users](Id),
    
    -- UpdatedById (users)
    CONSTRAINT FK_Tickets_UpdatedById_Users 
    FOREIGN KEY (UpdatedByEmployeeId)
    REFERENCES [dbo].[Users](Id),



                    -- Check Constraint --
    CONSTRAINT CK_Tickets_Title_NotEmpty
    CHECK (LEN(LTRIM(RTRIM(Title))) > 0)
);

-- */




/*

ALTER TABLE [dbo].[Tickets]
ADD
    
*/



-- Drop this table
-- DROP TABLE [dbo].[Tickets]






/*

-- AssignedById -- move to history
    AssignedById UNIQUEIDENTIFIER NULL,

    -- AssignedAt -- move to history
    AssignedAt DATETIME2(3) NULL,

    -- ReceivedBy (Users) -- move to history
    ReceivedBy UNIQUEIDENTIFIER NULL,

    -- ReceivedAt -- move to history
    ReceivedAt DATETIME2(3) NULL,

    -- CompletedBy -- move to history
    CompletedBy UNIQUEIDENTIFIER NULL,

    -- EscalatedAt -- move to history
    EscalatedAt DATETIME2(3) NULL,

*/



