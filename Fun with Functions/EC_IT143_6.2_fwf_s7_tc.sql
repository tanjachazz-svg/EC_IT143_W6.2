/*
Step 7 - Zero-Results-Expected Test
Check for differences between the ad hoc query and function.
*/

USE EC_IT143_DA;
GO

WITH LastNameTest AS
(
    SELECT
        ContactName,
        RIGHT(
            ContactName,
            CHARINDEX(' ', REVERSE(ContactName) + ' ') - 1
        ) AS AdHocLastName,
        dbo.fn_GetLastName(ContactName) AS FunctionLastName
    FROM dbo.t_w3_schools_customers
)
SELECT *
FROM LastNameTest
WHERE AdHocLastName <> FunctionLastName;
GO