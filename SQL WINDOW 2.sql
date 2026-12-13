CREATE DATABASE PROFIT_DB;

USE PROFIT_DB;

------------------------------------------------
-- LEAD FUNCTION 


CREATE  TABLE ProfitData (
    MonthNumber INT,
    MonthName VARCHAR(3),
    Product VARCHAR(50),
    Profit INT
);

INSERT INTO ProfitData (MonthNumber, MonthName, Product, Profit) VALUES
(1, 'Jan', 'Product A', 1000),
(2, 'Feb', 'Product A', 1500),
(3, 'Mar', 'Product A', 1200),
(4, 'Apr', 'Product A', 1700),
(5, 'May', 'Product A', 1300),
(6, 'Jun', 'Product A', 1600),
(1, 'Jan', 'Product B', 2000),
(2, 'Feb', 'Product B', 2500),
(3, 'Mar', 'Product B', 2200),
(4, 'Apr', 'Product B', 2700),
(5, 'May', 'Product B', 2300),
(6, 'Jun', 'Product B', 2600);

SELECT * FROM PROFITDATA;

SELECT *,LEAD(PROFIT) OVER(partition by PRODUCT ORDER BY MONTHNUMBER) AS NEXT_MONTH_PROFIT
FROM PROFITDATA;

SELECT *,LEAD(PROFIT) OVER(partition by PRODUCT ORDER BY MONTHNAME) AS NEXT_MONTH_PROFIT
FROM PROFITDATA;

SELECT MONTHNUMBER,MONTHNAME,SUM(PROFIT) AS TOT_PROFIT,
LEAD(SUM(PROFIT)) OVER(ORDER BY MONTHNUMBER )
FROM PROFITDATA
group by MONTHNUMBER,MONTHNAME
ORDER BY MONTHNUMBER;


------------------------------------------------
-- LAG FUNCTION 

SELECT * FROM PROFITDATA;

SELECT *,LAG(PROFIT) OVER(partition by PRODUCT ORDER BY MONTHNUMBER)
FROM PROFITDATA;

SELECT *,LAG(PROFIT) OVER(partition by PRODUCT ORDER BY MONTHNAME) AS NEXT_MONTH_PROFIT
FROM PROFITDATA;

SELECT MONTHNUMBER,MONTHNAME,SUM(PROFIT) AS TOT_PRO,
LAG(SUM(PROFIT)) OVER(ORDER BY MONTHNUMBER)AS PRE_MONTH
FROM PROFITDATA
group by  MONTHNUMBER,MONTHNAME
ORDER BY MONTHNUMBER;

------------------------------------------------
-- ISNULL AND COALESCE FUNCTION

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    PhoneNumber VARCHAR(20),
    Address VARCHAR(255)
);
INSERT INTO Customers (CustomerID, FirstName, LastName, Email, PhoneNumber, Address)
VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@example.com', '555-1234', '123 Elm St'),
(2, 'Bob', 'Smith', NULL, '555-5678', NULL),
(3, 'Charlie', 'Williams', 'charlie.williams@example.com', NULL, '456 Oak St'),
(4, 'Diana', 'Brown', NULL, NULL, '789 Pine St'),
(5, 'Eve', 'Davis', 'eve.davis@example.com', '555-8765', NULL);

SELECT * FROM Customers;

-- ISNULL 

SELECT 
  CUSTOMERID,
  IFNULL(EMAIL, 'EMAIL NA') AS EMAIL,
  IFNULL(PHONENUMBER, 'PH NOT AVA') AS PHONENUMBER
FROM CUSTOMERS;

-- COALESCE

SELECT 
  CUSTOMERID,
  COALESCE(EMAIL,PHONENUMBER, 'CONTACT_NA') AS COALESCE_FUN
FROM CUSTOMERS;

------------------------------------------------
-- FIRST VAL AND LAST VAL WINDOW FUNCTION 

CREATE DATABASE WINDOW_FUN;

USE WINDOW_FUN;

CREATE TABLE EmployeeSalaries (
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    Salary INT,
    Department VARCHAR(50)
);


INSERT INTO EmployeeSalaries (EmployeeID, EmployeeName, Salary, Department)
VALUES
(1, 'Alice', 50000, 'HR'),
(2, 'Bob', 60000, 'HR'),
(3, 'Charlie', 55000, 'HR'),
(4, 'David', 75000, 'Finance'),
(5, 'Eve', 80000, 'Finance'),
(6, 'Frank', 72000, 'Finance'),
(7, 'Grace', 90000, 'IT'),
(8, 'Heidi', 95000, 'IT'),
(9, 'Ivan', 87000, 'IT');

SELECT * FROM EmployeeSalaries;

SELECT *,first_value(SALARY) OVER(ORDER BY SALARY ASC) AS MIN_SAL
 FROM EmployeeSalaries;
 
 SELECT *,first_value(EmployeeName) OVER(ORDER BY SALARY ) AS EMP_MIN_SAL
 FROM EmployeeSalaries;
 
  SELECT *,first_value(EmployeeName) OVER(ORDER BY SALARY ) AS EMP_MIN_SAL
  ,first_value(SALARY) OVER(ORDER BY SALARY ) AS EMP_MIN_SAL
 FROM EmployeeSalaries;
 
 
SELECT *,first_value(EmployeeID) OVER(partition by DEPARTMENT ORDER BY SALARY ASC) AS FIRST_VAL
 FROM EmployeeSalaries;
 
 SELECT *,first_value(EmployeeID) OVER(partition by DEPARTMENT ORDER BY SALARY DESC) AS FIRST_VAL
 ,first_value(EmployeeNAME) OVER(partition by DEPARTMENT ORDER BY SALARY DESC) AS FIRST_VAL_ENAME
 FROM EmployeeSalaries;
 
 -- LAST VALUE 
 
 
 -- INCORRECT QUERY
 SELECT *,LAST_VALUE(EmployeeName) OVER(ORDER BY SALARY DESC) AS EMP_LOW_SAL
 FROM EmployeeSalaries;
 --
 
 -- CORRECT
  SELECT *,LAST_VALUE(EmployeeName) OVER(ORDER BY SALARY DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS EMP_LOW_SAL
 FROM EmployeeSalaries;


 SELECT *,LAST_VALUE(EmployeeName) OVER(ORDER BY SALARY DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS EMP_LOW_SAL
 ,LAST_VALUE(SALARY) OVER(ORDER BY SALARY DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS LOW_SAL
 FROM EmployeeSalaries;
 
  SELECT *,LAST_VALUE(EmployeeName) OVER(partition by DEPARTMENT ORDER BY SALARY DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS EMP_LOW_SAL
 ,LAST_VALUE(SALARY) OVER(partition by DEPARTMENT ORDER BY SALARY DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS LOW_SAL
 FROM EmployeeSalaries;