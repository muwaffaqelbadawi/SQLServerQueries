

-- ProjectMembers Table

-- /*

CREATE TABLE [dbo].[ProjectMembers] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    -- ProjectId
    ProjectId INT NOT NULL,

    -- EmployeeId
    EmployeeId INT NOT NULL,

    -- ProjectRoleId
    ProjectRoleId INT NOT NULL
);

-- */




/*

INSERT INTO dbo.ProjectMembers
(
    ProjectId,
    EmployeeId,
    ProjectRoleId
)
VALUES
-- ERP Help Desk System
(2, 3, 1), -- Ahmed = Project Manager
(2, 4, 3), -- Sara = Developer
(2, 5, 4), -- Khalid = QA

-- HR Portal
(3, 4, 1), -- Sara = Project Manager
(3, 5, 5), -- Fatima = Business Analyst

-- Inventory System
(4, 6, 2), -- Khalid = Team Lead
(4, 3, 3), -- Ahmed = Developer

-- Mobile App
(5, 4, 6), -- Fatima = UI/UX
(5, 5, 3), -- Sara = Developer

-- BI Dashboard
(6, 4, 2), -- Ahmed = Team Lead
(6, 6, 3); -- Khalid = Developer

*/



