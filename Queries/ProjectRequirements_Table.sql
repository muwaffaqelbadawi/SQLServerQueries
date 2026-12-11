

-- Requirements Table

-- /*

CREATE TABLE [dbo].[ProjectRequirements] (

                    -- Primary key --
    Id INT IDENTITY(1,1) PRIMARY KEY,



    -- ProjectId
    ProjectId INT NOT NULL,

    -- RequirementTitle
    RequirementTitle NVARCHAR(200) NULL,

    -- RequirementDescription
    RequirementDescription NVARCHAR(MAX) NULL,

    -- IsDeleted
    IsDeleted BIT NOT NULL DEFAULT 0,

    -- SortOrder
    SortOrder INT NOT NULL DEFAULT 0,
);

-- */




/*

INSERT INTO dbo.ProjectRequirements
(
    ProjectId,
    RequirementTitle,
    RequirementDescription,
    IsDeleted,
    SortOrder
)
VALUES

-- ERP Help Desk System
(
    2,
    'User Authentication',
    'The system must support secure login and JWT-based authentication.',
    0,
    1
),
(
    2,
    'Ticket Management',
    'Users must be able to create, update, assign, and close support tickets.',
    0,
    2
),

-- HR Portal
(
    3,
    'Employee Leave Requests',
    'Employees should be able to submit annual and sick leave requests online.',
    0,
    1
),
(
    3,
    'Approval Workflow',
    'Managers must approve or reject submitted leave requests.',
    0,
    2
),

-- Inventory Management System
(
    4,
    'Stock Tracking',
    'The system must track product quantities in real time.',
    0,
    1
),
(
    4,
    'Low Stock Alerts',
    'Notifications should be sent when inventory falls below threshold levels.',
    0,
    2
),

-- Mobile App
(
    5,
    'Push Notifications',
    'Mobile users should receive instant push notifications for ticket updates.',
    0,
    1
),
(
    5,
    'Offline Mode',
    'Users should be able to access cached data without internet connection.',
    0,
    2
),

-- BI Dashboard
(
    6,
    'Interactive Charts',
    'Dashboard must support dynamic filtering and interactive visualizations.',
    0,
    1
),
(
    6,
    'Export Reports',
    'Users should be able to export reports in PDF and Excel formats.',
    0,
    2
);

*/






