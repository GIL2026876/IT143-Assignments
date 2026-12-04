
/*
    Assignment: 5.2 Final Project - My Communities Analysis
    Community: Simpsons
    Author: Gilton Bitirosi
    Database: Simpsons

    Description:
    This script answers four questions about transaction amounts,
    employee departments, spending categories, and card transactions.
*/

USE [Simpsons];
GO


/*==============================================================
  QUESTION 1
  Author: Muwonge Ronald

  How do transaction amounts and spending categories compare
  between the Planet_Express and FBS_Viza_Costmo tables?
==============================================================*/

SELECT
    'Planet_Express' AS SourceTable,
    Card_Member AS MemberName,
    TRY_CONVERT(date, [Date]) AS TransactionDate,
    Category,
    TRY_CONVERT(decimal(18,2), Amount) AS TransactionAmount,
    CAST(NULL AS decimal(18,2)) AS TotalDebit,
    CAST(NULL AS decimal(18,2)) AS TotalCredit
FROM dbo.Planet_Express

UNION ALL

SELECT
    'FBS_Viza_Costmo' AS SourceTable,
    Member_Name AS MemberName,
    TRY_CONVERT(date, [Date]) AS TransactionDate,
    Description AS Category,
    CAST(NULL AS decimal(18,2)) AS TransactionAmount,
    TRY_CONVERT(decimal(18,2), Debit) AS TotalDebit,
    TRY_CONVERT(decimal(18,2), Credit) AS TotalCredit
FROM dbo.FBS_Viza_Costmo

ORDER BY
    SourceTable,
    TransactionDate;
GO


/*==============================================================
  QUESTION 2
  Author: Gilton Bitirosi

  Which departments have the largest number of employees,
  including active employees?
==============================================================*/

SELECT
    Department_Code,
    Department,
    COUNT(*) AS TotalEmployees,
    SUM(
        CASE
            WHEN UPPER(LTRIM(RTRIM(Status))) = 'ACTIVE'
            THEN 1
            ELSE 0
        END
    ) AS ActiveEmployees
FROM dbo.Family_Data
GROUP BY
    Department_Code,
    Department
ORDER BY
    TotalEmployees DESC;
GO


/*==============================================================
  QUESTION 3
  Author: Gilton Bitirosi

  Which expenditure categories have the highest total spending?
==============================================================*/

SELECT
    Category,
    COUNT(*) AS NumberOfTransactions,
    SUM(TRY_CONVERT(decimal(18,2), Amount)) AS TotalSpending
FROM dbo.Planet_Express
GROUP BY
    Category
ORDER BY
    TotalSpending DESC;
GO


/*==============================================================
  QUESTION 4
  Author: Gilton Bitirosi

  How do debit and credit totals differ across card members
  over time?
==============================================================*/

SELECT
    Member_Name AS CardMember,
    YEAR(TRY_CONVERT(date, [Date])) AS TransactionYear,
    MONTH(TRY_CONVERT(date, [Date])) AS TransactionMonth,
    SUM(TRY_CONVERT(decimal(18,2), Debit)) AS TotalDebit,
    SUM(TRY_CONVERT(decimal(18,2), Credit)) AS TotalCredit,
    SUM(TRY_CONVERT(decimal(18,2), Debit))
        - SUM(TRY_CONVERT(decimal(18,2), Credit)) AS DebitCreditDifference
FROM dbo.FBS_Viza_Costmo
WHERE TRY_CONVERT(date, [Date]) IS NOT NULL
GROUP BY
    Member_Name,
    YEAR(TRY_CONVERT(date, [Date])),
    MONTH(TRY_CONVERT(date, [Date]))
ORDER BY
    TransactionYear,
    TransactionMonth,
    CardMember;
GO
