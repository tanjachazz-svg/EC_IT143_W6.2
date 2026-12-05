/*
EC_IT143
Week 6.2 - User Defined Functions and Triggers
Fun with Triggers - Step 5
Student: TC

Purpose:
Test the trigger by updating a customer record
and checking the last modified date.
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
    LastModifiedDate
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;
GO