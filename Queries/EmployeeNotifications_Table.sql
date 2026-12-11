

-- Delivery-state junction table


-- EmployeeNotifications Table

-- /*

CREATE TABLE [dbo].[EmployeeNotifications]
(
                    -- Primary Key --
    Id INT IDENTITY(1,1) PRIMARY KEY,


    -- EmployeeId
    EmployeeId INT NOT NULL,

    -- NotificationId
    NotificationId INT NOT NULL,

    -- IsRead
    IsRead BIT NOT NULL DEFAULT 0,

    -- IsDeleted
    IsDeleted BIT NOT NULL DEFAULT 0
);

-- */






/*

INSERT INTO dbo.EmployeeNotifications
(
    EmployeeId,
    NotificationId,
    IsRead,
    IsDeleted
)
VALUES

-- ERP project notification
(
    -- 3,
    5,
    1,
    1,
    0
),

(
    -- 4,
    6,
    1,
    0,
    0
),

-- Meeting reminder
(
    -- 5,
    7,
    2,
    1,
    0
),

-- Risk alert
(
    -- 4,
    8,
    3,
    0,
    0
),

(
    -- 7,
    9,
    3,
    0,
    0
),

-- Task assignment
(
    -- 3,
    5,
    4,
    1,
    0
),

-- Deadline reminder
(
    -- 6,
    6,
    5,
    0,
    0
);

*/





