create database advance;

use advance;

-- COMMON TABLE EXPRESSION - TEMPORARY RESULT THAT CAN BE DAONE WITH SELECT,INSERT,UPDATE,DELETE


CREATE TABLE DETAILS (
 EMPLOYEEID INT PRIMARY KEY,
 FIRSTNAME VARCHAR(50),
 LASTNAME VARCHAR(50),
 DEPARTMENT VARCHAR(50),
 SALARY DECIMAL(10,2),
 HIREDATE DATE 
 );
 
 INSERT INTO DETAILS (EMPLOYEEID, FIRSTNAME, LASTNAME, DEPARTMENT, SALARY, HIREDATE) VALUES
(1, 'Ajay', 'Varshaan', 'Software Development', 60000.00, '2022-06-15'),
(2, 'Priya', 'Sharma', 'Human Resources', 45000.00, '2021-03-10'),
(3, 'Ravi', 'Kumar', 'Finance', 55000.00, '2020-07-22'),
(4, 'Sneha', 'Patel', 'Marketing', 50000.00, '2023-01-05'),
(5, 'Arjun', 'Mehta', 'Sales', 48000.00, '2022-09-18'),
(6, 'Divya', 'Nair', 'IT Support', 40000.00, '2021-11-25'),
(7, 'Karthik', 'Reddy', 'Software Development', 62000.00, '2023-04-30'),
(8, 'Neha', 'Singh', 'Operations', 47000.00, '2020-12-12'),
(9, 'Rahul', 'Das', 'Research', 70000.00, '2019-10-08'),
(10, 'Anjali', 'Menon', 'Administration', 42000.00, '2021-06-20');

select * from details;

CREATE temporary TABLE TABLE_1 AS
SELECT * FROM DETAILS ;

CREATE temporary TABLE TABLE_TEMP AS
SELECT * FROM DETAILS ;

SELECT * FROM TABLE_1;

-- EG1 : CTE 

WITH CTE AS(
SELECT * FROM TABLE_1
)
SELECT * FROM CTE;

--
WITH TEST_CTE AS(
SELECT EMPLOYEEID, FIRSTNAME FROM TABLE_1
WHERE EMPLOYEEID IN (2,4)
)
SELECT * FROM TEST_CTE;

--

CREATE TABLE TABLE_2 AS
WITH INS_CTE AS (
    SELECT * 
    FROM TABLE_1
    WHERE EMPLOYEEID IN (1, 2, 3)
)
SELECT * 
FROM INS_CTE;
select * FROM TABLE_2;

truncate TABLE_2;

CREATE TABLE TABLE_3 AS
WITH CTE AS(
SELECT * FROM TABLE_1 
WHERE EMPLOYEEID IN (1,2,3)
)
SELECT * FROM CTE;
SELECT * FROM TABLE_3;

--

WITH CTE_1 AS (
SELECT * FROM TABLE_TEMP WHERE EMPLOYEEID IN (2,4,6)
)

UPDATE TABLE_TEMP SET EMPLOYEEID =101
WHERE EMPLOYEEID IN (SELECT distinct EMPLOYEEID FROM CTE_1);

--



CREATE temporary TABLE EXAMPLE_5 AS 
WITH CTE_1 AS (
SELECT * FROM EXAMPLE_5 WHERE EMPLOYEEID IN (2,4,6)
)
UPDATE TABLE_TEMP SET EMPLOYEEID =101
WHERE EMPLOYEEID IN (SELECT distinct EMPLOYEEID FROM CTE_1);





CREATE TEMPORARY TABLE EXAMPLE_TEMP AS
WITH CTE_3 AS (
    SELECT * FROM TABLE_TEMP WHERE EMPLOYEEID = 1
),
CTE_4 AS (
    SELECT * FROM TABLE_TEMP WHERE EMPLOYEEID IN (3)
)
SELECT * FROM CTE_3
UNION ALL
SELECT * FROM CTE_4;


-- RECURSIVE CTE 

WITH recursive RCTE AS (
    -- Anchor query
    SELECT 1 AS N
    UNION ALL
    -- Recursive query
    SELECT N + 1 
    FROM RCTE 
    WHERE N < 5
)
SELECT * FROM RCTE;



WITH recursive RCTE2 AS (
SELECT 5 AS N
UNION ALL 
SELECT N+1 FROM  RCTE2 WHERE N<4
)
SELECT * FROM RCTE2;



WITH RECURSIVE R3 AS(
SELECT 1 AS N
UNION ALL
SELECT N+1 FROM R3 WHERE N<=4
)
SELECT ROUND(exp(SUM(LOG(N))),0) FROM R3;

 --
 
 -- STORE PROCEDURE
 
 create database testDB;

use testdb;

CREATE TABLE Employees_store (
    EmployeeID INT PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Email NVARCHAR(100) UNIQUE,
    DepartmentID INT,
    HireDate DATE,
    Salary DECIMAL(10, 2)
);


INSERT INTO Employees_store (EmployeeID, FirstName, LastName, Email, DepartmentID, HireDate, Salary)
VALUES 
(1, 'John', 'Smith', 'john.smith@example.com', 101, '2021-06-15', 75000.00),
(2, 'Jane', 'Doe', 'jane.doe@example.com', 102, '2020-03-10', 85000.00),
(3, 'Michael', 'Johnson', 'michael.johnson@example.com', 101, '2019-11-22', 95000.00),
(4, 'Emily', 'Davis', 'emily.davis@example.com', 103, '2022-01-05', 68000.00),
(5, 'William', 'Brown', 'william.brown@example.com', 102, '2018-07-19', 80000.00);

select *from Employees_store;
DELIMITER $$
CREATE PROCEDURE SP_TEST()
BEGIN
    SELECT * FROM Employees_store;
END $$
DELIMITER ;
CALL SP_TEST();

---
DELIMITER $$
CREATE procedure SP_TEST1()
BEGIN
SELECT FIRSTNAME,LASTNAME FROM Employees_store;
END $$
DELIMITER ;
CALL SP_TEST1();

--
DELIMITER $$
CREATE procedure SP_TESTS()
BEGIN
SELECT FIRSTNAME,LASTNAME,SALARY FROM Employees_store
WHERE SALARY >= 70000;
END$$
DELIMITER ;
CALL SP_TESTS();

DROP PROCEDURE SP_TEST1;


-- VIEWS - VIRTUAL TABLE, IT IS A STORED SQL QUERY 

CREATE temporary TABLE VIEWS AS
SELECT * FROM Employees_store;

CREATE VIEW IT_Employees AS
SELECT EmployeeID, FirstName, LastName, Salary
FROM Employees_store
WHERE Email = 'john.smith@example.com';
SELECT * FROM IT_Employees;

CREATE VIEW VIEW_2 AS(
SELECT EmployeeID,FIRSTNAME,LASTNAME,Email,DepartmentID FROM Employees_store
);
UPDATE VIEW_2 SET EmployeeID =100;

SELECT * FROM VIEW_2;

--
-- INDEX

SELECT * FROM Employees_store;

CREATE index IX_1 ON Employees_store(SALARY DESC);

CREATE INDEX IX_2 ON Employees_store(FIRSTNAME,LASTNAME);

--  

-- CLUSTER INDEX 


drop database Test_Index;
create database Test_Index;

use test_index;

drop table if exists students;
create table Students ( id int, name VARCHAR(50), age int, gender varchar(20));

insert into Students values
(1,'Raj',23,'M'),
(4,'Nitin',25,'M'),
(3,'Priya',21,'F'),
(2,'Nikita',20,'F'),
(5,'Monica',20,'F');

select * from Students;

create clustered index ix_1 on students (id);

create clustered index ix_2 on students (id desc);

drop index ix_1 on students;

create clustered index ix_3 on students (gender desc, age asc);

drop index ix_2 on students;

create nonclustered index ix_1 on students (gender desc, age asc)
drop index ix_1 on students;

drop index ix_3 on students;





