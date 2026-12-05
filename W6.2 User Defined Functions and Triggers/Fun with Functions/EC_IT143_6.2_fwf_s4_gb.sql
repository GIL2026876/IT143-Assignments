/*
Student: Gilton Bitirosi
Assignment: 6.2 User Defined Functions and Triggers
Script: 4

Research:
Microsoft SQL Server documentation explains how to create
user-defined functions using CREATE FUNCTION.

The LEFT function extracts characters from the beginning
of a string. CHARINDEX identifies the position of a space.

Research source:
https://learn.microsoft.com/en-us/sql/t-sql/statements/create-function-transact-sql

Next step:
Create a reusable scalar function for extracting first names.
*/

USE EC_IT143_DA;
GO

SELECT
    ContactName,
    LEFT(
        LTRIM(RTRIM(ContactName)),
        CHARINDEX(' ', LTRIM(RTRIM(ContactName)) + ' ') - 1
    ) AS FirstName
FROM dbo.t_w3_schools_customers;
GO