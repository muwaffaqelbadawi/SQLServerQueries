

-- /*

-- Add employees
INSERT INTO [dbo].[Employees]
(
       EmployeeCode
      ,EmployeeNumber
      ,FullArName
      ,FullEnName
      ,DepartmentId
      ,BranchId
      ,SectorId
      ,PositionId
      ,ProfessionId
      ,CompanyId
      ,Email
      ,Phone
      ,IsActive
      ,IsLocked
      ,IsDeleted
)
VALUES
(
    'EMP001',
    '100001',
    N'أحمد محمد علي',
    'Ahmed Mohamed Ali',
    1,
    1,
    1,
    2,
    2,
    2,
    'ahmed.ali@company.com',
    '0551000001',
    1,
    0,
    0
),
(
    'EMP002',
    '100002',
    N'سارة عبدالله حسن',
    'Sara Abdullah Hassan',
    2,
    1,
    2,
    3,
    3,
    2,
    'sara.hassan@company.com',
    '0551000002',
    1,
    0,
    0
),
(
    'EMP003',
    '100003',
    N'عامر ياسر القحطاني',
    'Aamir Yassir AlGahtani',
    3,
    2,
    1,
    4,
    4,
    2,
    'Aamie.Gahtany@company.com',
    '0551000003',
    1,
    1,
    0
),
(
    'EMP004',
    '100004',
    N'مريم إبراهيم صالح',
    'Mariam Ibrahim Saleh',
    1,
    2,
    3,
    2,
    1,
    2,
    'mariam.saleh@company.com',
    '0551000004',
    0,
    0,
    0
),
(
    'EMP005',
    '100005',
    N'يوسف محمود أحمد',
    'Yousef Mahmoud Ahmed',
    2,
    3,
    2,
    5,
    5,
    2,
    'yousef.ahmed@company.com',
    '0551000005',
    1,
    0,
    1
);

-- */

-- DBCC CHECKIDENT ('dbo.Employees', RESEED);



