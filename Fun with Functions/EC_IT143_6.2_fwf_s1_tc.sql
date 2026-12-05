/*
EC_IT143
Week 6.2 - User Defined Functions and Triggers
Fun with Functions - Step 1
Student: TC

Question:
How can we extract the first name from a customer's ContactName?
*/
/*
Begin Answer:

We can use SQL string functions to extract the first name
from the ContactName column. We will find the position of
the first space and return the characters before it.
*/
/*
Ad hoc query:
Extract the first name from ContactName.
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,
    LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS FirstName
FROM dbo.t_w3_schools_customers;
GO
/*
Research and Testing:

The LEFT() function returns characters from the beginning
of a text value.

CHARINDEX() finds the position of the first space.
Adding a space to ContactName prevents an error when a
contact has only one name.

The query was executed successfully and returned the
correct first names.
*/

/*
Research and Testing:

The LEFT() function returns characters from the beginning
of a text value.

CHARINDEX() finds the position of the first space.
Adding a space to ContactName prevents an error when a
contact has only one name.

The query was executed successfully and returned the
correct first names.
*/
/*
Create Scalar Function:
Function name: fn_GetFirstName
Purpose: Extract the first name from a full contact name.
*/

USE EC_IT143_DA;
GO

CREATE OR ALTER FUNCTION dbo.fn_GetFirstName
(
    @ContactName NVARCHAR(100)
)
RETURNS NVARCHAR(100)
AS
BEGIN
    RETURN LEFT(
        @ContactName,
        CHARINDEX(' ', @ContactName + ' ') - 1
    );
END;
GO

/*
Compare Ad Hoc Query with Scalar Function
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,
    LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS AdHocFirstName,
    dbo.fn_GetFirstName(ContactName) AS FunctionFirstName
FROM dbo.t_w3_schools_customers;
GO
/*
Zero-Results-Expected Test:
Check whether the ad hoc query and function disagree.
*/

USE EC_IT143_DA;
GO

WITH FirstNameTest AS
(
    SELECT
        ContactName,
        LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS AdHocFirstName,
        dbo.fn_GetFirstName(ContactName) AS FunctionFirstName
    FROM dbo.t_w3_schools_customers
)
SELECT *
FROM FirstNameTest
WHERE AdHocFirstName <> FunctionFirstName;
GO