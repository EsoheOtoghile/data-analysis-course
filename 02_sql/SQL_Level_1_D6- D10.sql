D6

SELECT
    e.Name,
    e.Department,
    e.Salary
FROM Employees AS e
WHERE e.Salary = (
    SELECT MAX(e2.Salary)
    FROM Employees AS e2
    WHERE e2.Department = e.Department
)
ORDER BY e.Salary DESC;

D7

SELECT
    e.Name,
    e.Department,
    e.Salary
FROM Employees AS e
WHERE e.Salary > (
    SELECT AVG(e2.Salary)
    FROM Employees AS e2
    WHERE e2.Department = e.Department
)
ORDER BY e.Salary DESC;

D8

SELECT
    e.Name,
    e.Department,
    e.Salary
FROM Employees AS e
WHERE e.Salary = (
    SELECT MIN(e2.Salary)
    FROM Employees AS e2
    WHERE e2.Department = e.Department
)
ORDER BY e.Salary ASC;

D9

SELECT
    e.Name,
    e.Department,
    e.Salary
FROM Employees AS e
WHERE e.Salary < (
    SELECT AVG(e2.Salary)
    FROM Employees AS e2
    WHERE e2.Department = e.Department
)
ORDER BY e.Salary ASC;

D10

SELECT
    e.Name,
    e.Department,
    e.Salary,
    (
        SELECT AVG(e2.Salary)
        FROM Employees AS e2
        WHERE e2.Department = e.Department
    ) AS Department_Avg_Salary,
    e.Salary - (
        SELECT AVG(e2.Salary)
        FROM Employees AS e2
        WHERE e2.Department = e.Department
    ) AS Salary_Difference
FROM Employees AS e
ORDER BY Salary_Difference DESC;











