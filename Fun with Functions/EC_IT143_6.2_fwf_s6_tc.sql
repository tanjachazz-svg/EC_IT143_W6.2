/*
Step 6 - Compare Ad Hoc Query with Scalar Function
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,
    RIGHT(
        ContactName,
        CHARINDEX(' ', REVERSE(ContactName) + ' ') - 1
    ) AS AdHocLastName,
    dbo.fn_GetLastName(ContactName) AS FunctionLastName
FROM dbo.t_w3_schools_customers;
GO