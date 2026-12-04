
/*
    Assignment: 5.2 Final Project - My Communities Analysis
    Community: MyFC
    Author: Gilton Bitirosi
    Database: MyFC

    Description:
    This script answers four questions about player salaries,
    team salary costs, player positions, and monthly salary expenditure.
*/

USE [MyFC];
GO

/*==============================================================
  QUESTION 1
  Author: Adam Claycamp

  Which player has the highest total salary, and which month
  was their biggest?
==============================================================*/

WITH PlayerMonthlySalary AS
(
    SELECT
        pd.pl_id,
        pd.pl_name,
        DATEFROMPARTS(
            YEAR(TRY_CONVERT(date, pf.as_of_date)),
            MONTH(TRY_CONVERT(date, pf.as_of_date)),
            1
        ) AS SalaryMonth,
        SUM(TRY_CONVERT(decimal(18,2), pf.mtd_salary)) AS MonthlySalary
    FROM dbo.tblPlayerFact AS pf
    INNER JOIN dbo.tblPlayerDim AS pd
        ON pf.pl_id = pd.pl_id
    WHERE TRY_CONVERT(date, pf.as_of_date) IS NOT NULL
    GROUP BY
        pd.pl_id,
        pd.pl_name,
        DATEFROMPARTS(
            YEAR(TRY_CONVERT(date, pf.as_of_date)),
            MONTH(TRY_CONVERT(date, pf.as_of_date)),
            1
        )
),
PlayerTotals AS
(
    SELECT
        pl_id,
        pl_name,
        SUM(MonthlySalary) AS TotalSalary
    FROM PlayerMonthlySalary
    GROUP BY pl_id, pl_name
),
TopPlayer AS
(
    SELECT TOP 1 WITH TIES
        pl_id,
        pl_name,
        TotalSalary
    FROM PlayerTotals
    ORDER BY TotalSalary DESC
)
SELECT
    tp.pl_name AS PlayerName,
    tp.TotalSalary,
    pms.SalaryMonth AS BiggestSalaryMonth,
    pms.MonthlySalary
FROM TopPlayer AS tp
INNER JOIN PlayerMonthlySalary AS pms
    ON tp.pl_id = pms.pl_id
WHERE pms.MonthlySalary =
(
    SELECT MAX(pms2.MonthlySalary)
    FROM PlayerMonthlySalary AS pms2
    WHERE pms2.pl_id = tp.pl_id
)
ORDER BY tp.TotalSalary DESC;
GO


/*==============================================================
  QUESTION 2
  Author:Gilton Bitirosi

  Which teams have the highest salary costs compared with
  their player counts?
==============================================================*/

SELECT
    td.t_code AS TeamCode,
    COUNT(DISTINCT pd.pl_id) AS PlayerCount,
    SUM(TRY_CONVERT(decimal(18,2), pf.mtd_salary)) AS TotalSalaryCost,
    CASE
        WHEN COUNT(DISTINCT pd.pl_id) = 0 THEN 0
        ELSE
            SUM(TRY_CONVERT(decimal(18,2), pf.mtd_salary))
            / COUNT(DISTINCT pd.pl_id)
    END AS SalaryCostPerPlayer
FROM dbo.tblPlayerDim AS pd
INNER JOIN dbo.tblTeamDim AS td
    ON pd.t_id = td.t_id
INNER JOIN dbo.tblPlayerFact AS pf
    ON pd.pl_id = pf.pl_id
GROUP BY
    td.t_code
ORDER BY
    TotalSalaryCost DESC;
GO


/*==============================================================
  QUESTION 3
  Author: Gilton Bitirosi

  How many players are in each position compared with
  the position target?
==============================================================*/

SELECT
    pos.p_code AS PositionCode,
    pos.p_name AS PositionName,
    pos.p_target AS PositionTarget,
    COUNT(DISTINCT pd.pl_id) AS ActualPlayerCount,
    COUNT(DISTINCT pd.pl_id) - pos.p_target AS DifferenceFromTarget
FROM dbo.tblPositionDim AS pos
LEFT JOIN dbo.tblPlayerDim AS pd
    ON pos.p_id = pd.p_id
GROUP BY
    pos.p_code,
    pos.p_name,
    pos.p_target
ORDER BY
    ActualPlayerCount DESC;
GO


/*==============================================================
  QUESTION 4
  Author: Gilton Bitirosi

  How does total salary expenditure change from month to month?
==============================================================*/

SELECT
    YEAR(TRY_CONVERT(date, pf.as_of_date)) AS SalaryYear,
    MONTH(TRY_CONVERT(date, pf.as_of_date)) AS SalaryMonth,
    SUM(TRY_CONVERT(decimal(18,2), pf.mtd_salary)) AS TotalSalaryExpenditure
FROM dbo.tblPlayerFact AS pf
WHERE TRY_CONVERT(date, pf.as_of_date) IS NOT NULL
GROUP BY
    YEAR(TRY_CONVERT(date, pf.as_of_date)),
    MONTH(TRY_CONVERT(date, pf.as_of_date))
ORDER BY
    SalaryYear,
    SalaryMonth;
GO
