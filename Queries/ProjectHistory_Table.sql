

-- ProjectHistory Table

-- Transaction / audit table

-- Detailed tabled about Projects



CREATE TABLE [dbo].[ProjectHistory] (

                    -- Primary key
    Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWSEQUENTIALID(),


    
    -- ProjectId
    ProjectId INT NOT NULL,

    -- ActionTypeId
    ActionTypeId INT NOT NULL,

    -- FieldName
    FieldName INT NOT NULL,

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

    -- PerformedById
    PerformedById UNIQUEIDENTIFIER NOT NULL,

    -- PerformedAt
    PerformedAt DATETIME2 NOT NULL,

    -- Notes
    Notes NVARCHAR(MAX) NULL,

    -- IsSystemAction
    IsSystemAction BIT NOT NULL DEFAULT 0,
);




