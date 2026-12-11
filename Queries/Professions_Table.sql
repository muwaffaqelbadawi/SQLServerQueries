

-- Professionals table

-- Lookup table



/*

CREATE TABLE [dbo].[Professions] (

                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,



    -- ProfessionCode
    ProfessionCode NVARCHAR(200) NOT NULL,
    
    -- ProfessionName
    ProfessionName NVARCHAR(200) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL  DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL,





                    -- Constraints --
    -- CONSTRAINT UQ_Professions_ProfessionCode UNIQUE (ProfessionCode)

);

*/


/*

CREATE UNIQUE INDEX UX_Employees_ProfessionCode
ON [dbo].[Professions](ProfessionCode)
WHERE ProfessionCode IS NOT NULL;

*/




-- /*

INSERT INTO [dbo].[Professions]
(
    ProfessionCode,
    ProfessionName,
    IsActive,
    SortOrder
)
VALUES
('ENG',  'Engineer',                 1, 1),
('DEV',  'Software Developer',       1, 2),
('ACC',  'Accountant',               1, 3),
('HR',   'Human Resources',          1, 4),
('ADM',  'Administrator',            1, 5),
('MGR',  'Manager',                  1, 6),
('SUP',  'Supervisor',               1, 7),
('TEC',  'Technician',               1, 8),
('ANA',  'Analyst',                  1, 9),
('OPS',  'Operations Officer',       1, 10),
('SEC',  'Security Officer',         1, 11),
('CSR',  'Customer Service Rep',     1, 12),
('FIN',  'Finance Officer',          1, 13),
('LEG',  'Legal Advisor',            1, 14),
('PRC',  'Procurement Officer',      1, 15),
('QAS',  'Quality Specialist',       1, 16),
('NET',  'Network Engineer',         1, 17),
('DBA',  'Database Administrator',   1, 18),
('PM',   'Project Manager',          1, 19),
('OTH',  'Other',                    1, 20);

-- */





