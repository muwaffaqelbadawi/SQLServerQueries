

-- RootHistory Table

-- Transaction / audit table

-- This table will record actions from all other tables

-- /*

CREATE TABLE [dbo].[RootHistory] (

                    -- Primary Key
    Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWSEQUENTIALID(),



    -- User ID (Users)
    UserId UNIQUEIDENTIFIER NOT NULL,

    -- ModuleId
    ModuleId INT NOT NULL,

    -- ActionTypeId
    ActionTypeId INT NOT NULL,

    -- Action date
    ActionDate DATETIME2(3) NOT NULL,

    -- OldValue
    OldValue NVARCHAR(MAX) NULL,

    -- NewValue
    NewValue NVARCHAR(MAX) NULL,

    -- IpAssress
    IpAssress NVARCHAR(250) NULL,

    -- UserAgent
    UserAgent NVARCHAR(250) NULL,

    -- Device
    Device NVARCHAR(200) NULL,

    -- Latitude
    Latitude DECIMAL(9,6) NULL,

    -- Longitude
    Longitude DECIMAL(9,6) NULL,

    -- Notes
    Notes NVARCHAR(MAX) NULL,
    

                    -- This table Foreign Keys References
    -- UserId
    CONSTRAINT RootHistory_UserId_Users
    FOREIGN KEY (UserId)
    REFERENCES [dbo].[Users](Id),

    -- ActionTypeId (AuditActionTypes)
    CONSTRAINT FK_RootHistory_ActionTypeId_RootHistoryActionTypes
    FOREIGN KEY (ActionTypeId)
    REFERENCES [dbo].[RootHistoryActionTypes](Id),

);

-- */


 -- Drop this table
 -- DROP TABLE [dbo].[RootHistory]





