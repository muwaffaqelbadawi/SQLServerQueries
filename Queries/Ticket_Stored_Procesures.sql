

-- Retrieve_Tickets_Statuses
CREATE PROCEDURE dbo.sp_Retrieve_Tickets_Statuses
AS
BEGIN
    SET NOCOUNT ON;

SELECT
    s.StatusName,
    COUNT(t.Id) AS TicketCount
FROM dbo.TicketStatuses AS s
LEFT JOIN dbo.Tickets AS t
    ON t.StatusId = s.Id
    AND t.IsDeleted = 0
GROUP BY s.StatusName, s.Id
ORDER BY TicketCount DESC;

END;
GO



-- 
CREATE PROCEDURE dbo.sp_Retrieve_Tickets_Prioeities
AS
BEGIN
    SET NOCOUNT ON;



END;
GO









