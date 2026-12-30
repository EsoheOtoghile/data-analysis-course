d31
SELECT
    Employee_ID,
    Name,
    Age,
    Department,
    Salary,
    Years_Experience
FROM Employees
WHERE Employee_ID IS NULL
    OR Name IS NULL
    OR Age IS NULL
    OR Department IS NULL
    OR Salary IS NULL
    OR Years_Experience IS NULL;

    D32
    DROP TABLE IF EXISTS #EmployeesCleaning;

CREATE TABLE #EmployeesCleaning (
    Employee_ID INT,
    Name VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    Years_Experience INT
);

INSERT INTO #EmployeesCleaning
VALUES
    (1, 'John Smith', 'Finance', 45000, 5),
    (2, 'Mary Jones', NULL, 38000, 3),
    (3, 'Peter Brown', 'IT', NULL, 4),
    (4, 'Sarah Wilson', 'HR', 40000, NULL),
    (5, 'David Taylor', NULL, NULL, NULL);

SELECT *
FROM #EmployeesCleaning
ORDER BY Employee_ID;

SELECT
    Employee_ID,
    Name,
    ISNULL(Department, 'Not Assigned') AS Department,
    ISNULL(Salary, 0) AS Salary,
    ISNULL(Years_Experience, 0) AS Years_Experience
FROM #EmployeesCleaning
ORDER BY Employee_ID;

D33

SELECT
    Employee_ID,
    Name,
    Current_Salary,
    Previous_Salary,
    Estimated_Salary,
    COALESCE(
        Current_Salary,
        Previous_Salary,
        Estimated_Salary,
        0
    ) AS Final_Salary
FROM #EmployeeSalarySources
ORDER BY Employee_ID;

SELECT
    Employee_ID,
    Name,
    Current_Salary,
    Previous_Salary,
    Estimated_Salary,
    COALESCE(
        Current_Salary,
        Previous_Salary,
        Estimated_Salary,
        0
    ) AS Final_Salary
FROM #EmployeeSalarySources
ORDER BY Employee_ID;

D34

SELECT
    Employee_ID,
    Name,
    Department,
    Salary,
    COUNT(*) AS Duplicate_Count
FROM #EmployeesDuplicates
GROUP BY
    Employee_ID,
    Name,
    Department,
    Salary
HAVING COUNT(*) > 1
ORDER BY Duplicate_Count DESC;

SELECT
    Employee_ID,
    Name,
    Department,
    Salary,
    COUNT(*) AS Duplicate_Count
FROM #EmployeesDuplicates
GROUP BY
    Employee_ID,
    Name,
    Department,
    Salary
HAVING COUNT(*) > 1
ORDER BY Duplicate_Count DESC;

D35

DROP TABLE IF EXISTS #EmployeesDuplicates;

CREATE TABLE #EmployeesDuplicates (
    Record_ID INT IDENTITY(1,1) PRIMARY KEY,
    Employee_ID INT,
    Name VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

INSERT INTO #EmployeesDuplicates
    (Employee_ID, Name, Department, Salary)
VALUES
    (1, 'John Smith', 'Finance', 45000),
    (2, 'Mary Jones', 'HR', 38000),
    (3, 'Peter Brown', 'IT', 32000),
    (4, 'Sarah Wilson', 'Finance', 40000),
    (5, 'David Taylor', 'IT', 35000),
    (2, 'Mary Jones', 'HR', 38000),
    (3, 'Peter Brown', 'IT', 32000),

    ;WITH DuplicateRecords AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY
                Employee_ID,
                Name,
                Department,
                Salary
            ORDER BY Record_ID
        ) AS Row_Num
    FROM #EmployeesDuplicates
)
SELECT *
FROM DuplicateRecords
ORDER BY Employee_ID, Row_Num;

BEGIN TRANSACTION;

;WITH DuplicateRecords AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY
                Employee_ID,
                Name,
                Department,
                Salary
            ORDER BY Record_ID
        ) AS Row_Num
    FROM #EmployeesDuplicates
)
DELETE FROM DuplicateRecords
WHERE Row_Num > 1;

SELECT @@ROWCOUNT AS Deleted_Records;

SELECT
    Employee_ID,
    Name,
    Department,
    Salary
FROM #EmployeesDuplicates
ORDER BY Employee_ID;

SELECT
    COUNT(*) AS Total_Employees,
    SUM(Salary) AS Total_Salary
FROM #EmployeesDuplicates;

SELECT
    COUNT(*) AS Total_Employees,
    SUM(Salary) AS Total_Salary
FROM #EmployeesDuplicates;

COMMIT TRANSACTION;

SELECT @@TRANCOUNT AS Active_Transactions;
   