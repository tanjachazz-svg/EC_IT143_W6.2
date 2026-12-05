/*
Step 9 - Prepare the Customers Table
Add a column to store the modifying SQL Server user.
*/

USE EC_IT143_DA;
GO

ALTER TABLE dbo.t_w3_schools_customers
ADD LastModifiedBy NVARCHAR(128) NULL;
GO