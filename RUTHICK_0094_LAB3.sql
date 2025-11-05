-----------------------------------------------------------------------------------------------------------------------------------------
-- Lab Experiment 03: Implementation of different types of SQL functions.

-- -----------------------------------------------------------------------------------------------------------------------------------------
-- STUDENT NAME: RUTHICK.K
-- USN: 1RUA24SCS0094
-- SECTION: B
-- -----------------------------------------------------------------------------------------------------------------------------------------
SELECT USER(), 
       @@hostname AS Host_Name, 
       VERSION() AS MySQL_Version, 
       NOW() AS Current_Date_Time;

-- Paste the Output below by execution of above command
CREATE DATABASE dblab3;
USE dblab3;

-- -----------------------------------------------------------------------------------------------------------------------------------------
-- PreCoded Relational Schema and Instance.
-- -----------------------------------------------------------------------------------------------------------------------------------------
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10, 2),
    BirthDate DATE,
    HireDate DATE
);

INSERT INTO Employees (FirstName, LastName, Salary, BirthDate, HireDate) VALUES
('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'),
('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'),
('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'),
('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15');

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) VALUES
('2024-07-15', 250.00, 1),
('2024-08-10', 175.50, 2),
('2024-09-01', 300.00, 3),
('2024-09-10', 450.75, 1),
('2024-08-25', 123.40, 4);
-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Print the Information of the Employee and Order Table. [ Hint: SELECT * FROM TABLENAME ]
-- Write the SQL Query below this line.

SELECT * FROM Employees,Orders;

# EmployeeID, FirstName, LastName, Salary, BirthDate, HireDate, OrderID, OrderDate, TotalAmount, EmployeeID


-- Output: 
/*
'4', 'Bob', 'Brown', '48000.90', '1978-03-12', '2018-09-15', '1', '2024-07-15', '250.00', '1'
'3', 'Alice', 'Johnson', '72000.10', '1982-11-30', '2015-05-25', '1', '2024-07-15', '250.00', '1'
'2', 'Jane', 'Smith', '65000.50', '1990-08-22', '2012-07-10', '1', '2024-07-15', '250.00', '1'
'1', 'John', 'Doe', '55000.30', '1985-06-15', '2010-01-20', '1', '2024-07-15', '250.00', '1'
'4', 'Bob', 'Brown', '48000.90', '1978-03-12', '2018-09-15', '2', '2024-08-10', '175.50', '2';
*/
-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Number Functions Section
-- ------------------------------------------------------------
/* a. Round Salaries: Round employee salaries to nearest integer */
SELECT salary, ROUND(salary) AS round_sal FROM Employees;

-- Output: 
/*# salary, round_sal
'55000.30', '55000'
'65000.50', '65001'
'72000.10', '72000'
'48000.90', '48001';
*/

/* b. Absolute Values: Show absolute values of salaries */
SELECT salary, ABS(salary) FROM Employees;
-- Output: 
# salary, ABS(salary)
/*'55000.30', '55000.30'
'65000.50', '65000.50'
'72000.10', '72000.10'
'48000.90', '48000.90';*/


/* c. Ceiling Values: Get ceiling values of order amounts */
SELECT TotalAmount,CEIL(TotalAmount) FROM Orders;
-- Output: 
/*
'250.00', '250'
'175.50', '176'
'300.00', '300'
'450.75', '451'
'123.40', '124';
*/
-- ------------------------------------------------------------
-- Aggregate Functions Section
-- ------------------------------------------------------------
/* a. Count of Employees: Find total number of employees */
SELECT COUNT(Employeeid) AS no_of_employees FROM Employees;
-- Output: 
/*
# no_of_employees
'4'

/

/* b. Sum of Salaries: Calculate total salary expense */
SELECT SUM(salary) FROM Employees;
-- Output:
/* 
# SUM(salary)
'240001.80';
*/
/* c. Average Order Amount: Find average order value */
SELECT AVG(salary) FROM employees;
-- Output: 
/*
# AVG(salary)
'60000.450000';
*/

/* d. Max/Min Salary: Find highest and lowest salaries */
SELECT MIN(salary),MAX(salary) FROM Employees;
-- Output: 
/*
# MIN(salary), MAX(salary)
'48000.90', '72000.10';
*/
-- ------------------------------------------------------------
-- Character Functions Section
-- ------------------------------------------------------------
/* a. Case Conversion: Show names in uppercase and lowercase */
SELECT UPPER(firstname) FROM Employees;
SELECT LOWER(firstname) AS low_name FROM Employees;
-- Output: 
/*
# UPPER(firstname)
'JOHN'
'JANE'
'ALICE'
'BOB'
'john'
'jane'
'alice'
'bob';

*/

/* b. Concatenate Names: Create full names */
SELECT CONCAT(firstname,lastname) FROM Employees;
-- Output: 
/*
# CONCAT(firstname,lastname)
'JohnDoe'
'JaneSmith'
'AliceJohnson'
'BobBrown'&;
*/
/* c. Extract Substring: Get first 3 characters of first names */
SELECT SUBSTR(firstname,1,3) FROM Employees;
-- Output: 
/*
# SUBSTR(firstname,1,3)
'Joh'
'Jan'
'Ali'
'Bob';
*/
-- ------------------------------------------------------------
-- Conversion Functions Section
-- ------------------------------------------------------------
/* Convert String to Date: Convert text to DATE type */
SELECT CAST(orderdate AS CHAR) from orders;
-- Output: 
/*
# CAST(orderdate AS CHAR)
'2024-07-15'
'2024-08-10'
'2024-09-01'
'2024-09-10'
'2024-08-25';
*/

-- ------------------------------------------------------------
-- Date Functions Section
-- ------------------------------------------------------------
/* a. Current Date/Time: Get current timestamp */
SELECT DATE(orderdate) AS SysDateTime FROM Orders;
-- Output: 
/*
# SysDateTime
'2024-07-15'
'2024-08-10'
'2024-09-01'
'2024-09-10'
'2024-08-25';
*/

/* b. Extract Year: Get year from order dates */
SELECT YEAR(OrderDate) FROM orders;
-- Output: 
/*
# YEAR(OrderDate)
2024
2024
2024
2024
2024;
*/
/* c. Add Months: Add 3 months to order dates */
SELECT orderid,orderdate,DATE_ADD(orderdate,INTERVAL 3 MONTH) AS ADDED_month from orders;
/*
'1', '2024-07-15', '2024-10-15'
'2', '2024-08-10', '2024-11-10'
'3', '2024-09-01', '2024-12-01'
'4', '2024-09-10', '2024-12-10'
'5', '2024-08-25', '2024-11-25';
*/

/* d. Days Since Order: Calculate days between order date and now */
SELECT DATEDIFF(orderdate,now()) AS days_since_order FROM Orders;
-- Output: 
/*
# days_since_order
'245'
'219'
'197'
'188'
'204';
*/

-- END of the Task -- 