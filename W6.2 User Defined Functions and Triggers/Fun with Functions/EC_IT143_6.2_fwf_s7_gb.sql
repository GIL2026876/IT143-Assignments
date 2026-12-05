/*
Student: Gilton Bitirosi
Assignment: 6.2 User Defined Functions and Triggers
Script: 7

Purpose:
Use a CTE to compare the ad hoc query with the function.
The expected result is zero rows because both methods
should return the same first name.
*/

USE EC_IT143_DA;
GO

WITH NameComparison AS
(
    SELECT
        ContactName,

        LEFT(
            LTRIM(RTRIM(ContactName)),
            CHARINDEX(' ', LTRIM(RTRIM(ContactName)) + ' ') - 1
        ) AS AdHocFirstName,

        dbo.fn_get_first_name(ContactName) AS FunctionFirstName

    FROM dbo.t_w3_schools_customers
)

SELECT *
FROM NameComparison
WHERE AdHocFirstName <> FunctionFirstName;
GO