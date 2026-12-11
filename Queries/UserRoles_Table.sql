

-- Lookup table

-- many-to-many Relationship

-- UserRoles table


-- /*

CREATE TABLE [dbo].[UserRoles] (

                    -- Composite Primary Key --
    UserId UNIQUEIDENTIFIER NOT NULL,
    RoleId UNIQUEIDENTIFIER NOT NULL,


                    -- Primary Key --
    CONSTRAINT PK_UserRoles 
    PRIMARY KEY (UserId, RoleId),



    /*

                    -- This table Foreign Keys References --

    -- UserId
    CONSTRAINT FK_UserRoles_UserId_Users
    FOREIGN KEY (UserId)
    REFERENCES [dbo].[Users](Id),

    -- Role_Id
    CONSTRAINT FK_UserRoles_RoleId_Roles
    FOREIGN KEY (RoleId)
    REFERENCES [dbo].[Roles](Id),

    */


);

-- */








/*

ALTER TABLE [dbo].[UserRoles]
ADD
    
    

*/



-- Drop this table
-- DROP TABLE [dbo].[UserRoles]




/*

-- Enforce rule during role assignment (real-world use)
INSERT INTO dbo.UserRoles (UserId, RoleId)
SELECT
    u.Id,
    r.Id
FROM dbo.Users u
INNER JOIN dbo.Employees e
    ON e.Id = u.EmployeeId
INNER JOIN dbo.Departments d
    ON d.Id = e.DepartmentId
INNER JOIN dbo.Roles r
    ON r.RoleName = 'Support'
WHERE
    d.DepartmentCode = 'IT';

*/









