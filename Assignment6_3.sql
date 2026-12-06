
/*
=========================================================
STUDENT: Gilton Bitirosi
COURSE: EC_IT143
ASSIGNMENT: 6.3 PERFORMANCE ANALYSIS
DATABASE: AdventureWorks
PURPOSE:
1. Analyze query performance.
2. Review actual execution plans.
3. Identify missing index recommendations.
4. Create indexes.
5. Compare performance before and after indexing.
=========================================================
*/

USE AdventureWorks2022;
GO

SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

/*
=========================================================
QUERY 1: PERSON.ADDRESS
PERFORMANCE ANALYSIS USING CITY
=========================================================
*/

-- STEP 1: Run the query before creating an index.

SELECT
    AddressID,
    AddressLine1,
    City,
    StateProvinceID,
    PostalCode
FROM Person.Address
WHERE City = 'Bothell';
GO

/*
In SSMS:
1. Select Include Actual Execution Plan (Ctrl + M).
2. Execute the query.
3. Open the Execution Plan tab.
4. Look for a Missing Index recommendation.
5. Right-click the recommendation.
6. Select Missing Index Details.
7. Review and save the suggested CREATE INDEX statement.
*/

-- STEP 2: Create the reviewed index.
-- Run this only after checking the recommendation
-- and confirming that an equivalent index does not exist.

IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Address_City_W6_3'
      AND object_id = OBJECT_ID('Person.Address')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Address_City_W6_3
    ON Person.Address (City)
    INCLUDE (AddressID, AddressLine1, StateProvinceID, PostalCode);
END;
GO

-- STEP 3: Run the same query again.

SELECT
    AddressID,
    AddressLine1,
    City,
    StateProvinceID,
    PostalCode
FROM Person.Address
WHERE City = 'Bothell';
GO


/*
=========================================================
QUERY 2: PERSON.PERSON
PERFORMANCE ANALYSIS USING FIRSTNAME
=========================================================
*/

-- STEP 1: Run the query before creating an index.

SELECT
    BusinessEntityID,
    FirstName,
    LastName,
    MiddleName
FROM Person.Person
WHERE FirstName = 'Ken';
GO

/*
In SSMS:
1. Enable Include Actual Execution Plan (Ctrl + M).
2. Execute the query.
3. Review the execution plan.
4. Look for a Missing Index recommendation.
5. Right-click it and select Missing Index Details.
6. Review the suggested index.
*/

-- STEP 2: Create the reviewed index.
-- Check the actual recommendation before using this
-- candidate definition.

IF NOT EXISTS
(
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Person_FirstName_W6_3'
      AND object_id = OBJECT_ID('Person.Person')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Person_FirstName_W6_3
    ON Person.Person (FirstName)
    INCLUDE (BusinessEntityID, LastName, MiddleName);
END;
GO

-- STEP 3: Run the same query again.

SELECT
    BusinessEntityID,
    FirstName,
    LastName,
    MiddleName
FROM Person.Person
WHERE FirstName = 'Ken';
GO


/*
=========================================================
FINAL PERFORMANCE CHECK
=========================================================
*/

-- Display indexes created for this assignment.

SELECT
    OBJECT_SCHEMA_NAME(object_id) AS SchemaName,
    OBJECT_NAME(object_id) AS TableName,
    name AS IndexName,
    type_desc AS IndexType
FROM sys.indexes
WHERE name IN
(
    'IX_Address_City_W6_3',
    'IX_Person_FirstName_W6_3'
);
GO

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO

/*
END OF ASSIGNMENT 6.3
*/
