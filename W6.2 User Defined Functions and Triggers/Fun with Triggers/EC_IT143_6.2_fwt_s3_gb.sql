/*
Student: Gilton Bitirosi
Assignment: 6.2 User Defined Functions and Triggers
Script: 3

Research:
SQL Server supports DML triggers that execute
automatically when INSERT, UPDATE, or DELETE
operations occur.

An AFTER UPDATE trigger can be used to maintain
a record's last modified date.

Research source:
https://learn.microsoft.com/en-us/sql/t-sql/statements/create-trigger-transact-sql

Next step:
Create and test an AFTER UPDATE trigger.
*/

USE EC_IT143_DA;
GO

SELECT TOP 5 *
FROM dbo.t_w3_schools_customers;
GO
