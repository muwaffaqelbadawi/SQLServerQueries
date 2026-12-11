

-- Lookup Table

-- NoteGroups Table

-- /*

CREATE TABLE [dbo].[NoteGroups] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,



    -- NoteGroupCode
    NoteGroupCode NVARCHAR(100) NOT NULL UNIQUE, -- (Low, Medium, High, Critical)

    -- NoteGroupName
    NoteGrouplName NVARCHAR(100) NOT NULL UNIQUE, -- (Low, Medium, High, Critical)

    -- IsActive
    IsActive BIT NOT NULL,

    -- SortOrder
    SortOrder INT NOT NULL
);

-- */








/*

INSERT INTO dbo.NoteGroups
(
    NoteGroupCode,
    NoteGroupName,
    IsActive,
    SortOrder
)
VALUES
    ('GENERAL',        'General Notes',          1, 1),
    ('MEETING',        'Meeting Notes',          1, 2),
    ('PROJECT',        'Project Notes',          1, 3),
    ('TASK',           'Task Notes',             1, 4),
    ('ISSUE',          'Issue Notes',            1, 5),
    ('RISK',           'Risk Notes',             1, 6),
    ('REQUIREMENT',    'Requirement Notes',      1, 7),
    ('TECHNICAL',      'Technical Notes',        1, 8),
    ('BUSINESS',       'Business Notes',         1, 9),
    ('PERSONAL',       'Personal Notes',         1, 10),
    ('ARCHIVE',        'Archived Notes',         1, 11);

*/






