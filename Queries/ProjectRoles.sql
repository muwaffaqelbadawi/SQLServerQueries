

-- Lookup table

-- many-to-many Relationship

-- ProjectRoles table



-- /*

CREATE TABLE [dbo].[ProjectRoles] (

                    -- Promary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    
    -- RoleCode
    RoleCode NVARCHAR(100) NOT NULL,
    
    -- RoleName
    RoleName NVARCHAR(100) NOT NULL,

    -- IsDeleted
    IsDeleted BIT NOT NULL DEFAULT 0,
 
    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0
);

-- */




/*

INSERT INTO dbo.ProjectRoles
(
    RoleCode,
    RoleName,
    IsDeleted,
    IsActive,
    SortOrder
)
VALUES
    ('PM',        'Project Manager', 0, 1, 1),
    ('TL',        'Team Lead',       0, 1, 2),
    ('DEV',       'Developer',       0, 1, 3),
    ('QA',        'QA Engineer',     0, 1, 4),
    ('BA',        'Business Analyst',0, 1, 5),
    ('UIUX',      'UI/UX Designer',  0, 1, 6);

*/





-- Drop this table
-- DROP TABLE [dbo].[ProjectRoles]



