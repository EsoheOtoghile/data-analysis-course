D21

SELECT
    Name,
    Department,
    Salary,
    ROW_NUMBER() OVER (
        ORDER BY Salary DESC
    ) AS Salary_Position
FROM Employees
ORDER BY Salary_Position;

D22

SELECT
    Name,
    Department,
    Salary,
    RANK() OVER (
        ORDER BY Salary DESC
    ) AS Salary_Rank
FROM Employees
ORDER BY Salary_Rank;

D23

SELECT
    Name,
    Department,
    Salary,
    DENSE_RANK() OVER (
        ORDER BY Salary DESC
    ) AS Salary_Dense_Rank
FROM Employees
ORDER BY Salary_Dense_Rank;

D24

SELECT
    Name,
    Department,
    Salary,
    RANK() OVER (
        PARTITION BY Department
        ORDER BY Salary DESC
    ) AS Department_Rank
FROM Employees
ORDER BY Department, Department_Rank;

D25

    WITH RankedEmployees AS (
    SELECT
        Name,
        Department,
        Salary,
        RANK() OVER (
            PARTITION BY Department
            ORDER BY Salary DESC
        ) AS Department_Rank
    FROM Employees
ORDER BY Department;