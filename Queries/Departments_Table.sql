

-- Departments table

-- Look up table


-- /*

CREATE TABLE [dbo].[Departments] (

                    -- Primary Key --
    Id INT Identity(1,1) PRIMARY KEY,



    -- DepartmentCode
    DepartmentCode NVARCHAR(20) NOT NULL,

    -- DepartmentName
    DepartmentName NVARCHAR(200) NOT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0
);

-- */







/*

INSERT INTO dbo.Departments
    
    (
        DepartmentCode,
        DepartmentName,
        IsActive,
        SortOrder 
    )
VALUES 
('HR',   'Human Resources',           1,    1),
('IT',   'Information Technology',    1,    2),
('FIN',  'Finance',                   1,    3),
('ACC',  'Accounting',                1,    4),
('OPS',  'Operations',                1,    5),
('SAL',  'Sales',                     1,    6),
('MKT',  'Marketing',                 1,    7),
('CS',   'Customer Service',          1,    8),
('PRC',  'Procurement',               1,    9),
('LEG',  'Legal',                     1,    0),
('ADM',  'Administration',            1,    1),
('RND',  'Research and Development,', 1,   12),
('QA',   'Quality Assurance',         1,   13),
('CMP',  'Compliance',                1,   14),
('SEC',  'Security',                  1,   15),
('LOG',  'Logistics',                 1,   16),
('SCM',  'Supply Chain',              1,   17),
('BD',   'Business Development',      1,   18),
('PMO',  'Project Management',        1,   19),
('AUD',  'Internal Audit',            1,   20);

*/





