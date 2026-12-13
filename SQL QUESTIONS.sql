CREATE DATABASE SQL_DB;

USE SQL_DB;

CREATE TABLE Emp (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10, 2)
);
INSERT INTO Emp (EmployeeID, FirstName, LastName, Department, Salary) VALUES
(1, 'John', 'Doe', 'HR', 55000.00),
(2, 'Jane', 'Smith', 'IT', 75000.00),
(3, 'Emily', 'Jones', 'Finance', 65000.00),
(4, 'Michael', 'Brown', 'IT', 80000.00),
(5, 'Sarah', 'Davis', 'HR', 60000.00),
(6, 'David', 'Wilson', 'Finance', 70000.00),
(7, 'Laura', 'Garcia', 'IT', 72000.00),
(8, 'Robert', 'Miller', 'HR', 58000.00),
(9, 'Sophia', 'Martinez', 'Finance', 67000.00),
(10, 'James', 'Anderson', 'IT', 81000.00);





-- 1) How do you select all columns from the Employees table?
SELECT * FROM EMP;


-- 2) How do you select only the FirstName and Last Name columns from the Employees table?
SELECT FIRSTNAME,LASTNAME FROM EMP;


-- 3) How do you find all employees who work in the 'IT' department?
SELECT * FROM EMP
WHERE department ='IT';

-- or
SELECT * FROM EMP
WHERE department LIKE 'IT';


-- 4) How do you select employees with a salary greater than 70,000?
SELECT * FROM EMP
WHERE SALARY > 70000;


-- 5) How do you sort the results by Last Name in ascending order?
SELECT * FROM EMP
ORDER BY LASTNAME;


-- 6) How do you select distinct departments from the Employees table?
SELECT DISTINCT DEPARTMENT FROM EMP;


-- 7) How do you count the number of employees in each department?
SELECT DEPARTMENT,COUNT(*) FROM EMP
GROUP BY DEPARTMENT;

SELECT DEPARTMENT,COUNT(EmployeeID) FROM EMP
GROUP BY DEPARTMENT;


-- 8) How do you find the maximum salary in the Employees table?
SELECT ROUND(MAX(SALARY),2) FROM EMP;

-- 9) How do you find the average salary of employees in the 'Finance' department?
SELECT ROUND(AVG(SALARY),2) FROM EMP
WHERE DEPARTMENT LIKE 'Finance';


-- 10) How do you select employees whose last name starts with 'M'?
SELECT * FROM EMP 
WHERE LASTNAME LIKE 'M%';





-- 1. How do you select employees who work in the 'IT' department and have a salary greater than 75,000?
SELECT * FROM EMP 
WHERE department LIKE 'IT' AND SALARY > 75000;


-- 2. How do you find employees who work in the 'HR' department or have a salary less than 60,000?
SELECT * FROM EMP
WHERE department LIKE 'HR' OR SALARY < 60000;



-- 3. How do you select employees who do not work in the 'Finance' department?
SELECT * FROM EMP 
WHERE department NOT LIKE 'Finance';

-- or

SELECT * FROM EMP 
WHERE department NOT IN ('Finance');

-- 4. How do you find employees whose salary is between 60,000 and 70,000 and who work in the 'Finance' department?

SELECT * FROM EMP 
WHERE SALARY between 60000 AND 70000 AND department IN ('Finance');

-- 5. How do you find employees who work in the 'IT' department and do not have a salary greater than 80,000?
SELECT * FROM EMP 
WHERE DEPARTMENT IN ('IT') AND NOT SALARY > 80000;

SELECT * FROM EMP 
WHERE DEPARTMENT = 'IT' AND SALARY <=80000;


-- 6. How do you find employees who work in the 'HR' or 'Finance' departments and have a salary greater than 65,000?

SELECT * FROM EMP 
WHERE DEPARTMENT IN ('HR','Finance') AND SALARY >65000;

SELECT * FROM EMP 
WHERE (DEPARTMENT IN ('HR') OR DEPARTMENT IN ('Finance')) AND SALARY > 65000;

-- 7. How do you select employees whose last name starts with 'D' and do not work in the 'HR' department?

SELECT * FROM EMP 
WHERE LASTNAME LIKE 'D%' AND department NOT IN ('HR');

-- 8. How do you find employees who do not work in the 'IT' department and have a salary greater than 70,000?
SELECT * FROM EMP 
WHERE department NOT IN ('IT') AND SALARY > 70000;


-- 9. How do you select employees who work in the 'IT' department and either have a salary greater 
-- than 75,000 or have the first name 'Laura'?

SELECT * FROM EMP 
WHERE department IN ('IT') AND SALARY >75000 OR FIRSTNAME LIKE 'Laura';

SELECT * FROM EMP 
WHERE (SALARY > 75000 OR FIRSTNAME LIKE 'Laura') AND department IN('IT');

-- 10. How do you find employees who do not work in the 'HR' or 'IT' departments?
SELECT * FROM EMP 
WHERE department NOT IN ('HR','IT');

--
--
--




CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    Country VARCHAR(50)
);


INSERT INTO Customers (CustomerID, CustomerName, Country)
VALUES 
(1, 'Alice', 'USA'),
(2, 'Bob', 'UK'),
(3, 'Charlie', 'Canada'),
(4, 'David', 'USA'),
(5, 'Eve', 'Australia');


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    ProductID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, ProductID)
VALUES 
(101, 1, '2024-08-01', 1001),
(102, 1, '2024-08-03', 1002),
(103, 2, '2024-08-04', 1001),
(104, 3, '2024-08-05', 1003),
(105, 5, '2024-08-06', 1004);


CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10, 2)
);


INSERT INTO Products (ProductID, ProductName, Price)
VALUES 
(1001, 'Laptop', 1000),
(1002, 'Smartphone', 700),
(1003, 'Tablet', 500),
(1004, 'Headphones', 200),
(1005, 'Smartwatch', 300);



select * from Customers;

select * from Orders;

select * from Products;


-- 1) Write an SQL query to find the names of customers who have placed an order.
SELECT * FROM CUSTOMERS AS C INNER JOIN ORDERS AS O ON
C.CustomerID = O.CustomerID;

SELECT DISTINCT CustomerName FROM CUSTOMERS AS C INNER JOIN ORDERS AS O ON
C.CustomerID = O.CustomerID;

-- 2) Find the list of customers who have not placed any orders.
SELECT * FROM CUSTOMERS AS C LEFT JOIN ORDERS AS O 
ON C.CustomerID = O.CustomerID
WHERE O.ORDERID IS NULL;

SELECT DISTINCT CustomerName FROM CUSTOMERS AS C LEFT JOIN ORDERS AS O 
ON C.CustomerID = O.CustomerID
WHERE O.ORDERID IS NULL;

-- 3) List all orders along with the product name and price.
SELECT * FROM  ORDERS AS O  INNER JOIN PRODUCTS AS P
ON P.PRODUCTID = O.PRODUCTID;


--  4) Find the names of customers and their orders, including customers who haven't placed any orders.
SELECT DISTINCT * FROM CUSTOMERS AS C LEFT JOIN ORDERS AS O 
ON C.CustomerID = O.CustomerID;

SELECT DISTINCT CustomerName,ORDERID FROM CUSTOMERS AS C LEFT JOIN ORDERS AS O 
ON C.CustomerID = O.CustomerID;
-- 5) Retrieve a list of products that have never been ordered.

SELECT * FROM  PRODUCTS AS P  LEFT JOIN ORDERS AS O
ON P.PRODUCTID = O.PRODUCTID
WHERE O.ORDERDATE IS NULL;

SELECT  P.PRODUCTID,PRODUCTNAME FROM PRODUCTS AS P   LEFT JOIN ORDERS AS O
ON P.PRODUCTID = O.PRODUCTID
WHERE O.ORDERDATE IS NULL;

-- 6) Find the total number of orders placed by each customer.

SELECT DISTINCT CustomerName,COUNT(ORDERID) FROM  ORDERS AS O  INNER JOIN CUSTOMERS AS C
ON O.CUSTOMERID = C.CUSTOMERID
GROUP BY CUSTOMERNAME;

-- OR 


-- 7) Display the customers, the products they've ordered, and the order date. Include customers who haven't placed any orders.
SELECT CUSTOMERNAME,PRODUCTID,ORDERDATE FROM CUSTOMERS AS C LEFT JOIN ORDERS AS O 
ON C.CUSTOMERID = O.CUSTOMERID;

SELECT 
    C.CustomerName,
    P.ProductID,
    P.ProductName,
    O.OrderDate
FROM Customers AS C
LEFT JOIN Orders AS O 
    ON C.CustomerID = O.CustomerID
LEFT JOIN Products AS P 
    ON O.ProductID = P.ProductID;
    
SELECT CUSTOMERNAME,P.PRODUCTID,ORDERDATE,PRODUCTNAME FROM CUSTOMERS AS C LEFT JOIN ORDERS AS O 
ON C.CUSTOMERID = O.CUSTOMERID 
LEFT JOIN PRODUCTS AS P 
ON P.PRODUCTID = O.PRODUCTID;


select * from Customers;

select * from Orders;

select * from Products;


-- 6) IDENTIFY PAIRS OF CUSTOMERS WHO LIVE IN THE SAME COUNTRY
SELECT x.customername,y.customername FROM CUSTOMERS AS X JOIN CUSTOMERS AS Y
ON X.COUNTRY = Y.COUNTRY AND X.CUSTOMERID <> Y.CUSTOMERID
AND X.CUSTOMERID > Y.CUSTOMERID;

-- 7) FIND THE CUSTOMER WHO AS SPEND THE MOST OF THIER ORDERS

SELECT CUSTOMERNAME FROM
(SELECT CUSTOMERNAME,SUM(PRICE),dense_rank() OVER(ORDER BY SUM(PRICE) desc) AS DR
 FROM CUSTOMERS AS C INNER JOIN ORDERS AS O ON 
C.CUSTOMERID = O.CUSTOMERID INNER JOIN PRODUCTS AS P ON 
O.PRODUCTID = P.PRODUCTID
GROUP BY CUSTOMERNAME) AS M WHERE DR =1;

-- 8) FIND CUSTOMERS WHO HAVE ORDERED MORE THAN ONT TYPE OF PRODUCTS
SELECT DISTINCT CustomerName,COUNT(PRODUCTID) FROM  ORDERS AS O  INNER JOIN CUSTOMERS AS C
ON O.CUSTOMERID = C.CUSTOMERID
GROUP BY CUSTOMERNAME
HAVING COUNT(PRODUCTID) > 1;


-- 9) LIST ALL PRODUCTS AND THIER CORRESPONDING ORDERS, USING RIGHT JOIN, INCLUDING PRODUCTS THAT HAVE NEVER BEEN ORDERED 

SELECT ORDERID,P.PRODUCTID,PRODUCTNAME FROM ORDERS AS O RIGHT JOIN PRODUCTS AS P ON 
O.PRODUCTID = P.PRODUCTID;

-- 10) RETRIVE ALL ORDERS PLACED BY CUSTOMERS FROM THE USA
SELECT ORDERID FROM  CUSTOMERS AS C INNER JOIN ORDERS AS O  ON O.CUSTOMERID = C.CUSTOMERID
WHERE COUNTRY IN ('USA');

-- 11)FIND ALL NAMES OF THE CUSTOMER WHO HAVE ORDERED A PRODUCT PRICED ABOVE $500
SELECT  CUSTOMERNAME,PRICE FROM CUSTOMERS AS C INNER JOIN ORDERS AS O ON 
C.CUSTOMERID = O.CUSTOMERID INNER JOIN 
PRODUCTS AS P ON P.PRODUCTID = O.PRODUCTID
WHERE PRICE > 500;

-- 12) FIND CUSTOMER WHO HAVE ORDERED THE SAME PRODUCT MORE THAN ONCE 
SELECT distinct M.CUSTOMERNAME FROM
(SELECT CUSTOMERNAME,PRODUCTID,COUNT(ORDERID) 
 FROM  CUSTOMERS AS C 
 INNER JOIN ORDERS AS O  ON O.CUSTOMERID = C.CUSTOMERID
 GROUP BY CUSTOMERNAME,PRODUCTID
 HAVING COUNT(ORDERID) > 1) AS M



