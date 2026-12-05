/*
Student: Gilton Bitirosi
Assignment: 6.2 User Defined Functions and Triggers
Script: 6

Purpose:
Compare the ad hoc first-name extraction with the
newly created scalar function.
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,

    LEFT(
        LTRIM(RTRIM(ContactName)),
        CHARINDEX(' ', LTRIM(RTRIM(ContactName)) + ' ') - 1
    ) AS AdHocFirstName,

    dbo.fn_get_first_name(ContactName) AS FunctionFirstName

FROM dbo.t_w3_schools_customers;
GO