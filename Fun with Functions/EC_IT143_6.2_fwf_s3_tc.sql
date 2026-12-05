/*
EC_IT143
Week 6.2 - Fun with Functions
Step 3 - Ad Hoc Query
Student: TC

Question:
How can we extract the first name from ContactName?
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,
    LEFT(
        ContactName,
        CHARINDEX(' ', ContactName + ' ') - 1
    ) AS FirstName
FROM dbo.t_w3_schools_customers;
GO