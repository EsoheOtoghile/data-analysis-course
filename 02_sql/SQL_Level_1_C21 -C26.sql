C21

SELECT
    E1.Name AS Employee_1,
    E2.Name AS Employee_2,
    E1.Department
FROM Employees AS E1
INNER JOIN Employees AS E2
    ON E1.Department = E2.Department
    AND E1.Employee_ID < E2.Employee_ID
ORDER BY
    E1.Department,
    E1.Employee_ID,
    E2.Employee_ID;

    C22
    
SELECT
    E1.Name AS Higher_Paid_Employee,
    E2.Name AS Lower_Paid_Employee,
    E1.Department,
    E1.Salary AS Higher_Salary,
    E2.Salary AS Lower_Salary,
    E1.Salary - E2.Salary AS Salary_Difference
FROM Employees AS E1
INNER JOIN Employees AS E2
    ON E1.Department = E2.Department
WHERE E1.Salary > E2.Salary
ORDER BY Salary_Difference DESC;

C23

SELECT
    E1.Name AS Higher_Paid_Employee,
    E2.Name AS Lower_Paid_Employee,
    E1.Department,
    E1.Salary AS Higher_Salary,
    E2.Salary AS Lower_Salary,
    E1.Years_Experience AS Experience_1,
    E2.Years_Experience AS Experience_2,
    E1.Salary - E2.Salary AS Salary_Difference,
    E2.Years_Experience - E1.Years_Experience
        AS Experience_Difference
FROM Employees AS E1
INNER JOIN Employees AS E2
    ON E1.Department = E2.Department
WHERE E1.Salary > E2.Salary

C24

SELECT Department
FROM Employees

UNION

SELECT Department
FROM Departments

ORDER BY Department;

C25

SELECT Department
FROM Employees

UNION ALL

SELECT Department
FROM Departments

ORDER BY Department;

C26

SELECT Department
FROM Employees

INTERSECT

SELECT Department
FROM Departments

ORDER BY Department;



    AND E1.Years_Experience < E2.Years_Experience
ORDER BY Salary_Difference DESC;

