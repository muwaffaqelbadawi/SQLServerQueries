

-- Users table



/*

CREATE TABLE [Auth].[Users] (

                    -- Primary key --
    Id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWSEQUENTIALID(),
    
    
    -- EmployeeId
    EmployeeId INT NOT NULL,

    -- Username
    Username NVARCHAR(250) NULL,

    -- NormalizedUsername
    NormalizedUsername NVARCHAR(250) NULL UNIQUE,

    -- Email
    Email NVARCHAR(250) NULL,

    -- NormalizedEmail
    NormalizedEmail NVARCHAR(250) NULL UNIQUE,

    -- Phone
    Phone NVARCHAR(250) NULL UNIQUE,

    -- PasswordHash
    PasswordHash NVARCHAR(MAX) NOT NULL,
    
    -- LastPasswordChangedAt (Time UTC)
    LastPasswordChangedAt DATETIME2 NULL,

    -- FailedLoginAttempts
    FailedLoginAttempts INT NOT NULL DEFAULT 0,

    -- LastLoginAt
    LastLoginAt DATETIME2 NULL,

    -- CreatedById (User.Id)
    CreatedBy UNIQUEIDENTIFIER NULL, -- Self-referencing (can be NULL)

    -- CreatedAt (Time UTC) --
    CreatedAt DATETIME2(3) NOT NULL DEFAULT SYSUTCDATETIME(),



    -- ModifiedById (User.Id)
    ModifiedById UNIQUEIDENTIFIER NULL,

    -- ModifiedAt (Time UTC)
    ModifiedAt DATETIME2(3) NULL,

    

    -- LookedById
    LookedById UNIQUEIDENTIFIER NOT NULL,

    -- LockedAt
    LockedAt DATETIME2(3) NULL,

    -- LockoutEnd (Time UTC)
    LockoutEnd DATETIME2(3) NULL,

    -- IsLocked (Boolean)
    IsLocked BIT NOT NULL DEFAULT 0,




    -- DeletedById
    DeletedById UNIQUEIDENTIFIER NULL,

    -- DeleteAt
    DeletedAt DATETIME2(3) NULL,

     -- IsDeleted (Boolean)
    IsDeleted BIT NOT NULL DEFAULT 0,



     -- IsActive
    IsActive BIT NOT NULL DEFAULT 1,

    -- RowVersion
    RowVersion ROWVERSION


    /*

                    -- This table Foreign Keys References --

    -- CreatedBy
    CONSTRAINT FK_Users_CreatedBy_Users
    FOREIGN KEY (CreatedBy)
    REFERENCES [dbo].[Users](Id),

    -- UpdatedBy
    CONSTRAINT FK_Users_UpdatedBy_Users
    FOREIGN KEY (UpdatedBy)
    REFERENCES [dbo].[Users](Id),



    */


                     -- UNIQUE --

    -- CONSTRAINT UQ_Users_NormalizedUserName UNIQUE (NormalizedUserName),
 
    -- CONSTRAINT UQ_Users_NormalizedEmail UNIQUE (NormalizedEmail),




                    -- Check --
    -- CONSTRAINT CK_Users_FailedLoginAttempts CHECK (FailedLoginAttempts >= 0),


                    -- Version --
    
);


*/



 /*

    -- Index for the RoleId
    -- CREATE INDEX IX_Users_RoleId ON [dbo].[Users](RoleId);

    -- Index for CreatedBy
    -- CREATE INDEX IX_Users_CreatedBy ON [dbo].[Users](CreatedBy);

    -- Index for UpdatedBy
    -- CREATE INDEX IX_Users_UpdatedBy ON [dbo].[Users](UpdatedBy);


    -- CREATE UNIQUE INDEX UX_Employees_NormalizedUserName
    -- ON [dbo].[Users](NormalizedUserName)
    -- WHERE NormalizedUserName IS NOT NULL;


    -- CREATE UNIQUE INDEX UX_Employees_NormalizedEmail
    -- ON [dbo].[Users](NormalizedEmail)
    -- WHERE NormalizedEmail IS NOT NULL;

 */





/*

ALTER TABLE [dbo].[Users]
ADD
    CONSTRAINT UQ_Users_EmployeeId
    UNIQUE (EmployeeId)

*/






 /*

ALTER TABLE [dbo].[Users]
ADD 

    --  CONSTRAINT UQ_Users_Email UNIQUE (Email);

    -- RolePermissionId UNIQUEIDENTIFIER NOT NULL,

    -- CONSTRAINT PermissionModule_RolePermissionId_Permissions
    -- FOREIGN KEY (RolePermissionId)
    -- REFERENCES [dbo].[RolePermissions](PK_RolePermissions)



    -- Consistency
    CHECK (
    (Status = 'Locked' AND IsLocked = 1)
    OR
    (Status <> 'Locked' AND IsLocked = 0)
);


 */





 /*

INSERT INTO [dbo].[Users] (FullName, Email)
VALUES 
-- ('Ahmed', 'ahmed@company.com'),
-- ('Khalid', 'khalid@company.com'),
-- ('Omer', 'omer@company.com'),
-- ('Sara', 'sara@company.com')
-- ('Tariq', 'tariq@company.com')

 */





/*

 UPDATE Auth.Users
 SET ConcurrencyStamp = CAST(NEWID() AS NVARCHAR(36))
 WHERE ConcurrencyStamp IS NULL;

*/


/*

UPDATE Auth.Users
SET SecurityStamp = CAST(NEWID() AS NVARCHAR(36))
WHERE SecurityStamp IS NULL;

*/





-- Removes all rows but keep table's structure
-- Dosn't work with FKs

-- TRUNCATE TABLE [dbo].[Users];








-- Count the number of columns in the Users table
-- SELECT COUNT(*) FROM Users;







