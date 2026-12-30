D36

DROP TABLE IF EXISTS #EmployeesTextCleaning;

CREATE TABLE #EmployeesTextCleaning (
    Employee_ID INT,
    Name VARCHAR(100),
    Department VARCHAR(50)
);

INSERT INTO #EmployeesTextCleaning
VALUES
    (1, '  John Smith', 'Finance  '),
    (2, 'Mary Jones  ', '  HR'),
    (3, '  Peter Brown  ', '  IT  '),
    (4, 'Sarah Wilson', '  Finance  '),
    (5, '  David Taylor  ', 'IT');

SELECT *
FROM #EmployeesTextCleaning
ORDER BY Employee_ID;

D37

SELECT
    Employee_ID,
    Name AS Original_Name,
    LTRIM(Name) AS Left_Trimmed,
    RTRIM(Name) AS Right_Trimmed,
    TRIM(Name) AS Cleaned_Name,
    TRIM(Department) AS Cleaned_Department,
    DATALENGTH(Name) -
        DATALENGTH(TRIM(Name)) AS Spaces_Removed

        D38

        DROP TABLE IF EXISTS #EmployeesReplaceCleaning;

CREATE TABLE #EmployeesReplaceCleaning (
    Employee_ID INT,
    Name VARCHAR(100),
    Department VARCHAR(50),
    Phone VARCHAR(30),
    Salary_Text NVARCHAR(30)
);

INSERT INTO #EmployeesReplaceCleaning

SELECT
    Employee_ID,
    Name,
    Department AS Original_Department,
    REPLACE(REPLACE(Department, '-', ' '),
        '_', ' ') AS Cleaned_Department,
    Phone AS Original_Phone,
    REPLACE(REPLACE(Phone, '-', ''),
        ' ', '') AS Cleaned_Phone,
    Salary_Text AS Original_Salary,
    REPLACE(REPLACE(Salary_Text, N'£', ''),
        ',', '') AS Cleaned_Salary
FROM #EmployeesReplaceCleaning
ORDER BY Employee_ID;

D39

DROP TABLE IF EXISTS #EmployeesConversion;

CREATE TABLE #EmployeesConversion (
    Employee_ID INT,
    Name VARCHAR(100),
    Salary_Text NVARCHAR(30)
);

INSERT INTO #EmployeesConversion
VALUES
    (1, 'John Smith', N'£45,000'),
    (2, 'Mary Jones', N'£38,000'),
    (3, 'Peter Brown', N'£32,000'),
    (4, 'Sarah Wilson', N'£40,000'),
    (5, 'David Taylor', N'£35,000'),
    (6, 'James Wilson', N'Unknown'),
    (7, 'Emily Davies', N'N/A'),
    (8, 'Grace Taylor', NULL);

SELECT *
FROM #EmployeesConversion
ORDER BY Employee_ID;


VALUES
    (1, 'John Smith', 'Finance-UK',
        '07700-900-123', N'£45,000'),
    (2, 'Mary Jones', 'Human_Resources',
        '07700 900 124', N'£38,000'),
    (3, 'Peter Brown', 'IT-Manchester',
        '07700-900-125', N'£32,000'),
    (4, 'Sarah Wilson', 'Finance_UK',
        '07700 900 126', N'£40,000'),
    (5, 'David Taylor', 'IT_Manchester',
        '07700-900-127', N'£35,000');

SELECT *
FROM #EmployeesReplaceCleaning
ORDER BY Employee_ID;


FROM #EmployeesTextCleaning
ORDER BY Employee_ID;

D37

DROP TABLE IF EXISTS #EmployeesCaseCleaning;

CREATE TABLE #EmployeesCaseCleaning (
    Employee_ID INT,
    Name VARCHAR(100),
    Department VARCHAR(50),
    Email VARCHAR(100)
);

INSERT INTO #EmployeesCaseCleaning
VALUES
    (1, '  john smith', 'Finance',
        'JOHN@EXAMPLE.COM'),
    (2, 'MARY JONES  ', 'hr',
        'Mary@Example.com'),
    (3, 'Peter Brown', 'iT',
        'PETER@EXAMPLE.COM'),
    (4, '  sarah wilson  ', 'FINANCE',
        'Sarah@Example.COM'),
    (5, 'David Taylor', 'it',
        'DAVID@EXAMPLE.COM');

SELECT *
FROM #EmployeesCaseCleaning
ORDER BY Employee_ID;

SELECT
    Employee_ID,
    Name AS Original_Name,
    UPPER(TRIM(Name)) AS Standardised_Name,
    Department AS Original_Department,
    UPPER(TRIM(Department)) AS Standardised_Department,
    Email AS Original_Email,
    LOWER(TRIM(Email)) AS Standardised_Email
FROM #EmployeesCaseCleaning
ORDER BY Employee_ID;

SELECT
    CAST('45000' AS DECIMAL(10,2)) AS Cast_Salary,
    CONVERT(DECIMAL(10,2), '45000') AS Convert_Salary,
    TRY_CAST('45000' AS DECIMAL(10,2)) AS TryCast_Salary,
    TRY_CAST('Unknown' AS DECIMAL(10,2)) AS Invalid_Salary;

    SELECT
    Employee_ID,
    Name,
    Salary_Text AS Original_Salary,
    REPLACE(REPLACE(Salary_Text, N'£', ''),
        ',', '') AS Cleaned_Salary,
    TRY_CAST(
        REPLACE(REPLACE(Salary_Text, N'£', ''),
            ',', '')
        AS DECIMAL(10,2)
    ) AS Numeric_Salary
FROM #EmployeesConversion
ORDER BY Employee_ID;


FROM CleanedSalaries;


;WITH CleanedSalaries AS (
    SELECT
        Employee_ID,
        Name,
        Salary_Text,
        TRY_CAST(
            REPLACE(REPLACE(Salary_Text, N'£', ''),
                ',', '')
            AS DECIMAL(10,2)
        ) AS Numeric_Salary
    FROM #EmployeesConversion
)
SELECT
    COUNT(*) AS Total_Employees,
    COUNT(Numeric_Salary) AS Valid_Salaries,
    COUNT(*) - COUNT(Numeric_Salary) AS Unavailable_Salaries,
    SUM(Numeric_Salary) AS Total_Salary,
    AVG(Numeric_Salary) AS Average_Salary,
    MIN(Numeric_Salary) AS Minimum_Salary,
    MAX(Numeric_Salary) AS Maximum_Salary
FROM CleanedSalaries;

D40

-- D40: Final Data Cleaning Assessment

DROP TABLE IF EXISTS #EmployeeAssessment;

CREATE TABLE #EmployeeAssessment (
    Record_ID INT IDENTITY(1,1) PRIMARY KEY,
    Employee_ID INT,
    Name VARCHAR(100),
    Department VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(30),
    Salary_Text NVARCHAR(30)

    -- D40A - Task 1: Count all employee records

SELECT
    COUNT(*) AS Total_Records
FROM #EmployeeAssessment;

-- D40A - Task 2: Identify records containing NULL values

SELECT
    Record_ID,
    Employee_ID,
    Name,
    Email,
    Salary_Text
FROM #EmployeeAssessment
WHERE Email IS NULL
   OR Salary_Text IS NULL
ORDER BY Record_ID;

-- D40A - Task 3: Count missing values

SELECT
    COUNT(*) AS Total_Records,
    COUNT(*) - COUNT(Email) AS Missing_Emails,
    COUNT(*) - COUNT(Salary_Text) AS Missing_Salaries
FROM #EmployeeAssessment;

-- D40A - Task 4: Identify duplicate records

SELECT
    Employee_ID,
    Name,
    Department,
    Email,
    Phone,
    Salary_Text,
    COUNT(*) AS Duplicate_Count
FROM #EmployeeAssessment

-- D40B - Task 1: Preview duplicate records

;WITH DuplicateRecords AS (
    SELECT
        Record_ID,
        Employee_ID,
        Name,

        -- D40B - Task 2: Safely remove duplicate records

BEGIN TRANSACTION;

;WITH DuplicateRecords AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY
                Employee_ID,
                Name,
                Department,
                Email,
                Phone,
                Salary_Text
            ORDER BY Record_ID
        ) AS Row_Num
    FROM #EmployeeAssessment
)
DELETE FROM DuplicateRecords
WHERE Row_Num > 1;

SELECT @@ROWCOUNT AS Deleted_Records;

SELECT
    COUNT(*) AS Remaining_Records,
    COUNT(DISTINCT Employee_ID) AS Unique_Employees
FROM #EmployeeAssessment;

SELECT *
FROM #EmployeeAssessment
ORDER BY Record_ID;
        Department,
        Email,
        Phone,
        Salary_Text,
        ROW_NUMBER() OVER (
            PARTITION BY
                Employee_ID,
                Name,
                Department,
                Email,
                Phone,
                Salary_Text
            ORDER BY Record_ID
        ) AS Row_Num
    FROM #EmployeeAssessment
)
SELECT *
FROM DuplicateRecords
WHERE Row_Num > 1
ORDER BY Record_ID;

-- D40B - Task 3: Verify before committing

SELECT
    @@TRANCOUNT AS Active_Transactions,
    XACT_STATE() AS Transaction_State,
    COUNT(*) AS Remaining_Records,
    COUNT(DISTINCT Employee_ID) AS Unique_Employees
FROM #EmployeeAssessment;

-- D40B - Task 3: Commit the transaction

COMMIT TRANSACTION;

-- Verify successful transaction completion

SELECT
    @@TRANCOUNT AS Active_Transactions,
    XACT_STATE() AS Transaction_State,
    COUNT(*) AS Remaining_Records,
    COUNT(DISTINCT Employee_ID) AS Unique_Employees
FROM #EmployeeAssessment;

-- D40B - Final transaction status check

SELECT
    @@TRANCOUNT AS Active_Transactions,
    XACT_STATE() AS Transaction_State;

-- D40C - Text cleaning and NULL handling

SELECT
    Employee_ID,

    UPPER(TRIM(Name)) AS Cleaned_Name,

    UPPER(
        REPLACE(
            REPLACE(TRIM(Department), '-', ' '),
            '_', ' '
        )
    ) AS Cleaned_Department,

    ISNULL(
        LOWER(TRIM(Email)),
        'Not Provided'
    ) AS Cleaned_Email,

    REPLACE(
        REPLACE(Phone, '-', ''),
        ' ', ''
    ) AS Cleaned_Phone,

    COALESCE(
        Salary_Text,
        N'Not Provided'
    ) AS Salary_Status

FROM #EmployeeAssessment
ORDER BY Employee_ID;

-- D40D - Data type conversion and salary validation

;WITH SalaryConversion AS (
    SELECT
        Employee_ID,
        UPPER(TRIM(Name)) AS Cleaned_Name,
        Salary_Text AS Original_Salary,

        REPLACE(
            REPLACE(Salary_Text, N'£', ''),
            ',', ''
        ) AS Cleaned_Salary,

        TRY_CAST(
            REPLACE(
                REPLACE(Salary_Text, N'£', ''),
                ',', ''
            ) AS DECIMAL(10,2)
        ) AS Numeric_Salary

    FROM #EmployeeAssessment
)
SELECT
    Employee_ID,
    Cleaned_Name,
    Original_Salary,
    Cleaned_Salary,
    Numeric_Salary,

    CASE
        WHEN Original_Salary IS NULL
            THEN 'Missing'
        WHEN Numeric_Salary IS NULL
            THEN 'Invalid'
        ELSE 'Valid'
    END AS Salary_Quality

FROM SalaryConversion
ORDER BY Employee_ID;

-- D40E - Final business analysis and management reporting

;WITH CleanedEmployees AS (
    SELECT
        Employee_ID,
        UPPER(TRIM(Name)) AS Cleaned_Name,

        UPPER(
            REPLACE(
                REPLACE(TRIM(Department), '-', ' '),
                '_', ' '
            )
        ) AS Cleaned_Department,

        LOWER(TRIM(Email)) AS Cleaned_Email,

        Salary_Text,

        TRY_CAST(
            REPLACE(
                REPLACE(Salary_Text, N'£', ''),
                ',', ''
            ) AS DECIMAL(10,2)
        ) AS Numeric_Salary

    FROM #EmployeeAssessment
)
SELECT
    COUNT(*) AS Total_Employees,

    COUNT(DISTINCT Cleaned_Department)
        AS Total_Departments,

    COUNT(*) - COUNT(Cleaned_Email)
        AS Missing_Emails,

    COUNT(Numeric_Salary)
        AS Valid_Salaries,

    SUM(CASE
        WHEN Salary_Text IS NOT NULL
         AND Numeric_Salary IS NULL
        THEN 1 ELSE 0
    END) AS Invalid_Salaries,

    SUM(CASE
        WHEN Salary_Text IS NULL
        THEN 1 ELSE 0
    END) AS Missing_Salaries,

    SUM(Numeric_Salary) AS Total_Salary,

    AVG(Numeric_Salary) AS Average_Salary,

    MIN(Numeric_Salary) AS Minimum_Salary,

    MAX(Numeric_Salary) AS Maximum_Salary,

    CAST(
        100.0 * COUNT(Numeric_Salary)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS Salary_Completeness_Percentage

FROM CleanedEmployees;



























