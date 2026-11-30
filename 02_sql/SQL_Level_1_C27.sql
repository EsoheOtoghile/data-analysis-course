C27

SELECT Department
FROM Employees

EXCEPT

SELECT Department
FROM Departments

ORDER BY Department;
