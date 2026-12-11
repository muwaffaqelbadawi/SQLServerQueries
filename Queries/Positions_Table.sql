

-- Positions table

-- Lookup table


-- /*

CREATE TABLE [dbo].[Positions] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    -- PositionCode
    PositionCode NVARCHAR(50) NOT NULL,
    
    -- PositionName
    PositionName NVARCHAR(200) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0
);

-- */






-- /*

INSERT INTO [dbo].[Positions]
(
    PositionCode,
    PositionName,
    IsActive,
    SortOrder
)
VALUES
('CEO', 'Chief Executive Officer', 1, 1),
('CTO', 'Chief Technology Officer', 1, 2),
('CFO', 'Chief Financial Officer', 1, 3),
('COO', 'Chief Operating Officer', 1, 4),
('DIR_IT', 'IT Director', 1, 5),
('DIR_HR', 'HR Director', 1, 6),
('DIR_FIN', 'Finance Director', 1, 7),
('MGR_IT', 'IT Manager', 1, 8),
('MGR_HR', 'HR Manager', 1, 9),
('MGR_FIN', 'Finance Manager', 1, 10),
('LEAD_DEV', 'Technical Lead', 1, 11),
('SR_DEV', 'Senior Developer', 1, 12),
('JR_DEV', 'Junior Developer', 1, 13),
('ANALYST', 'Business Analyst', 1, 14),
('HR_SPEC', 'HR Specialist', 1, 15),
('ACCOUNTANT', 'Accountant', 1, 16),
('ADMIN', 'Administrator', 1, 17),
('INTERN', 'Intern', 1, 18);

-- */


