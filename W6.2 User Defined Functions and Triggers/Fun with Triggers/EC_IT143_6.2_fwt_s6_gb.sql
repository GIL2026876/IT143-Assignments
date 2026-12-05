/*
Student: Gilton Bitirosi
Assignment: 6.2 User Defined Functions and Triggers
Script: 6

Next question:
How can I track which SQL Server user last modified
a customer record?

Current thinking:
SUSER_SNAME() returns the current SQL Server login name.

Next step:
Update the existing trigger to record both
LastModified and LastModifiedBy.
*/

USE EC_IT143_DA;
GO

CREATE OR ALTER TRIGGER dbo.trg_customers_last_modified
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE c
    SET
        LastModified = SYSDATETIME(),
        LastModifiedBy = SUSER_SNAME()
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
        ON c.CustomerID = i.CustomerID;
END;
GO

-- Test the updated trigger.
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
    LastModified,
    LastModifiedBy
FROM dbo.t_w3_schools_customers
WHERE CustomerID =
(
    SELECT MIN(CustomerID)
    FROM dbo.t_w3_schools_customers
);

ROLLBACK TRANSACTION;
GO
