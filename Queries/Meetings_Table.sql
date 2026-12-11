

-- Meetings


CREATE TABLE [dbo].[Meetings] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,

    -- ProjectId
    ProjectId INT NOT NULL,

    -- Title
    Title NVARCHAR(200) NULL,

    -- Location
    LocationId INT NULL,

    -- MeetingDate
    MeetingDate Date NOT NULL,

    -- StartTime
    StartTime DateTime2 NOT NULL,

    -- EndTime
    EndTime DATETIME2 NOT NULL,

    -- Content
    Content NVARCHAR(MAX) NULL,

    -- Summary
    Summary NVARCHAR(MAX) NULL,
);
