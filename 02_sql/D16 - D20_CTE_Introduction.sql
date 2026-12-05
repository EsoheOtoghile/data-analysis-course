D16

WITH HighSalaryEmployees AS (
    SELECT
        Name,
        Department,
        Salary
    FROM Employees
    WHERE Salary > 40000
)
SELECT
    Name,
    Department,
    Salary
FROM HighSalaryEmployees
ORDER BY Salary DESC;

D17

WITH DepartmentSummary AS (
    SELECT
        Department,
        COUNT(*) AS Total_Employees,
        SUM(Salary) AS Total_Salary,
        AVG(Salary) AS Average_Salary
    FROM Employees
    GROUP BY Department
)
SELECT
    Department,
    Total_Employees,
    Total_Salary,
    Average_Salary
FROM DepartmentSummary
ORDER BY Total_Salary DESC;

D18

WITH DepartmentSummary AS (
    SELECT
        Department,
        COUNT(*) AS Total_Employees,
        SUM(Salary) AS Total_Salary,
        AVG(Salary) AS Average_Salary
    FROM Employees
    GROUP BY Department
)
SELECT
    Department,
    Total_Employees,
    Total_Salary,
    Average_Salary
FROM DepartmentSummary
WHERE Total_Salary > 100000
ORDER BY Total_Salary DESC;

D19

WITH DepartmentAverage AS (
    SELECT
        Department,
        AVG(Salary) AS Average_Salary
    FROM Employees
    GROUP BY Department
),
AboveAverageEmployees AS (
    SELECT
        e.Name,
        e.Department,
        e.Salary,
        d.Average_Salary,
        e.Salary - d.Average_Salary AS Salary_Difference
    FROM Employees AS e
    INNER JOIN DepartmentAverage AS d
        ON e.Department = d.Department
    WHERE e.Salary > d.Average_Salary


    D20

    WITH DepartmentAverage AS (
    SELECT
        Department,
        AVG(Salary) AS Average_Salary
    FROM Employees
    GROUP BY Department
),
BelowAverageEmployees AS (
    SELECT
        e.Name,
        e.Department,
        e.Salary,
        d.Average_Salary,
        d.Average_Salary - e.Salary AS Salary_Shortfall
    FROM Employees AS e
    INNER JOIN DepartmentAverage AS d
        ON e.Department = d.Department
    WHERE e.Salary < d.Average_Salary
)
SELECT
    Name,
    Department,
    Salary,
    Average_Salary,
    Salary_Shortfall
FROM BelowAverageEmployees
ORDER BY Salary_Shortfall DESC;

















)
SELECT
    Name,
    Department,
    Salary,
    Average_Salary,
    Salary_Difference
FROM AboveAverageEmployees
ORDER BY Salary_Difference DESC;



































