/*
EC_IT143
Week 6.2 - Fun with Triggers
Step 4 - Create AFTER UPDATE Trigger
Student: TC

Purpose:
Automatically record the date and time whenever
a customer record is updated.
*/

USE EC_IT143_DA;
GO

CREATE OR ALTER TRIGGER dbo.trg_UpdateLastModifiedDate
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE c
    SET LastModifiedDate = GETDATE()
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
        ON c.CustomerID = i.CustomerID;
END;
GO