/*
EC_IT143
Week 6.2 - Fun with Functions
Step 5 - Create Scalar Function
Student: TC

Function: fn_GetLastName
Purpose: Extract the last name from a full contact name.
*/

USE EC_IT143_DA;
GO

CREATE OR ALTER FUNCTION dbo.fn_GetLastName
(
    @ContactName NVARCHAR(100)
)
RETURNS NVARCHAR(100)
AS
BEGIN
    RETURN RIGHT(
        @ContactName,
        CHARINDEX(' ', REVERSE(@ContactName) + ' ') - 1
    );
END;
GO