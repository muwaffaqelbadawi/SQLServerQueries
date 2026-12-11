SELECT
    name,
    state_desc,
    recovery_model_desc
FROM sys.databases
WHERE name = N'HelpDeskDB';