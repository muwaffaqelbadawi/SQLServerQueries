

-- Employees table



--/*

CREATE TABLE [dbo].[Employees] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    

    -- EmployeeNumber
    EmployeeNumber NVARCHAR(100) NULL,

    -- FullArName
    FullArName NVARCHAR(250) NULL,

    -- FullEnName
    FullEnName NVARCHAR(250) NULL,

    -- ManagerId
    ManagerId INT NULL, -- Self-refrencing

    -- HireDate
    HireDate DATE NULL,

    -- EmploymentStatusId
    EmploymentStatusId INT NULL,

    -- DepartmentId
    DepartmentId INT NULL,

    -- BranchId
    BranchId INT NULL,

    -- SectorId
    SectorId INT NULL,

    -- PositionId
    PositionId INT NULL,

    -- ProfessionId
    ProfessionId INT NULL,

     -- CompanyId
    CompanyId INT NULL,

    -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- IsDeleted
    IsDeleted BIT NOT NULL DEFAULT 0,

);


-- */




/*

 CREATE UNIQUE INDEX UX_Employees_UserId
 ON [dbo].[Employees](UserId)
 WHERE UserId IS NOT NULL;

 */




/*

ALTER TABLE [dbo].[Employees]
ADD

*/

    


-- UserId






-- Drop this table
-- DROP TABLE [dbo].[Employees]





