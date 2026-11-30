D1

SELECT
    Name,
    Department,
    Salary
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
)
ORDER BY Salary DESC;

D2

SELECT
    Name,
    Department,
    Salary
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
    WHERE Department = 'Finance'
)
ORDER BY Salary DESC;

D3

SELECT
    Name,
    Department,
    Salary
FROM Employees
WHERE Department IN (
    SELECT Department
    FROM Employees
    WHERE Salary > 50000
)
ORDER BY Department, Salary DESC;

D4

SELECT
    Name,
    Department,
    Salary
FROM Employees
WHERE Department NOT IN (
    SELECT Department
    FROM Employees
    WHERE Salary > 50000
)
ORDER BY Department, Salary DESC;

D5

SELECT
    Department,
    SUM(Salary) AS Total_Salary
FROM Employees
GROUP BY Department
HAVING SUM(Salary) > (
    SELECT AVG(Department_Total)
    FROM (
        SELECT SUM(Salary) AS Department_Total
        FROM Employees
        GROUP BY Department
    ) AS Department_Salaries
)
ORDER BY Total_Salary DESC;




