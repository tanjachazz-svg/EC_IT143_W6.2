/*
Step 11 - Test the Last Modified Date and User Trigger
*/

USE EC_IT143_DA;
GO

UPDATE dbo.t_w3_schools_customers
SET ContactName = ContactName
WHERE CustomerID = 1;
GO

SELECT
    CustomerID,
    ContactName,
    LastModifiedDate,
    LastModifiedBy
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;
GO