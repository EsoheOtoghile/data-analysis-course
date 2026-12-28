D26
Select
    Name,
    Department,
    Salary,
    SUM(Salary) OVER () AS Company_Total_Salary
FROM Employees
ORDER BY Salary DESC;

D27
SELECT
    Name,
    Department,
    Salary,
    AVG(Salary) OVER () AS Company_Average_Salary
FROM Employees
ORDER BY Salary DESC;

D28
SELECT
    Name,
    Department,
    Salary,
    SUM(Salary) OVER (
        ORDER BY Salary DESC, Employee_ID
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS Running_Total_Salary
FROM Employees
ORDER BY Salary DESC, Employee_ID;

D29
SELECT
    Name,
    Department,
    Salary,
    LAG(Salary) OVER (
        ORDER BY Salary DESC, Employee_ID
    ) AS Previous_Salary,
    LEAD(Salary) OVER (
        ORDER BY Salary DESC, Employee_ID
    ) AS Next_Salary
FROM Employees
ORDER BY Salary DESC, Employee_ID;

D30
SELECT
    Name,
    Department,
    Salary,

    SUM(Salary) OVER () AS Company_Total_Salary,

    AVG(Salary) OVER () AS Company_Average_Salary,

    AVG(Salary) OVER (
        PARTITION BY Department
    ) AS Department_Average_Salary,

    RANK() OVER (
        PARTITION BY Department
        ORDER BY Salary DESC
    ) AS Department_Salary_Rank,

    SUM(Salary) OVER (
        ORDER BY Salary DESC, Employee_ID
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS Running_Total_Salary,

    LAG(Salary) OVER (
        ORDER BY Salary DESC, Employee_ID
    ) AS Previous_Salary,

    Salary - LAG(Salary) OVER (
        ORDER BY Salary DESC, Employee_ID
    ) AS Salary_Difference

FROM Employees
ORDER BY Salary DESC, Employee_ID;