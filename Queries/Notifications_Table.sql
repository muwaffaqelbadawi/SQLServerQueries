

-- Notifications Table

/*

CREATE TABLE [dbo].[Notifications] (

                    -- Primary Key
    Id INT IDENTITY(1,1) PRIMARY KEY,


    -- Title
    Title NVARCHAR(100) NOT NULL,

    -- Message
    Message NVARCHAR(MAX) NOT NULL,

    -- NotificationTypeId
    NotificationTypeId INT NOT NULL,
);

*/






/*

INSERT INTO dbo.Notifications
(
    Title,
    Message,
    NotificationTypeId
)
VALUES
(
    'New Project Assigned',
    'You have been assigned to a new project: ERP Help Desk System.',
    1
),
(
    'Meeting Reminder',
    'A project meeting is scheduled today at 10:00 AM.',
    2
),
(
    'Risk Alert',
    'A new high-impact risk has been identified in your project.',
    3
),
(
    'Task Deadline Approaching',
    'A task assigned to you is due within the next 24 hours.',
    4
),
(
    'System Maintenance Notice',
    'The system will undergo maintenance tonight from 12 AM to 2 AM.',
    5
),
(
    'Project Update Available',
    'Project status has been updated to In Progress.',
    6
),
(
    'Approval Required',
    'Your approval is required for a pending request.',
    7
);

*/


-- Drop this table
-- DROP TABLE [dbo].[Notifications]



