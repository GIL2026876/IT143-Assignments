/*
Student: Gilton Bitirosi
Assignment: 6.2 User Defined Functions and Triggers
Script: 5

Purpose:
Test whether the AFTER UPDATE trigger automatically
records the date and time a customer record is modified.

The transaction is rolled back to preserve the original data.
*/

USE EC_IT143_DA;
GO

BEGIN TRANSACTION;

UPDATE dbo.t_w3_schools_customers
SET CustomerName = CustomerName
WHERE CustomerID =
(
    SELECT MIN(CustomerID)
    FROM dbo.t_w3_schools_customers
);

SELECT
    CustomerID,
    CustomerName,
    LastModified
FROM dbo.t_w3_schools_customers
WHERE CustomerID =
(
    SELECT MIN(CustomerID)
    FROM dbo.t_w3_schools_customers
);

ROLLBACK TRANSACTION;
GO
