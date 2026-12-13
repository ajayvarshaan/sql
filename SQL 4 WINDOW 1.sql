
CREATE DATABASE STUDENT ;

USE STUDENT;

CREATE TABLE Students (
    student_name VARCHAR(100),
    subject VARCHAR(100),
    marks INT
);


INSERT INTO Students (student_name, subject, marks)
VALUES 

('Alice', 'Math', 85),
('Alice', 'Science', 88),
('Alice', 'English', 92),


('Bob', 'Math', 90),
('Bob', 'Science', 78),
('Bob', 'English', 85),


('Charlie', 'Math', 85),
('Charlie', 'Science', 82),
('Charlie', 'English', 80),


('David', 'Math', 92),
('David', 'Science', 91),
('David', 'English', 89),


('Eve', 'Math', 90),
('Eve', 'Science', 85),
('Eve', 'English', 87),


('Frank', 'Math', 75),
('Frank', 'Science', 72),
('Frank', 'English', 78),

('Grace', 'Math', 85),
('Grace', 'Science', 89),
('Grace', 'English', 90);

SELECT * FROM STUDENTS ;


--  WINDOW FUNCTION  
-- ROW NUMBER,DENSE RANK ,RANK
--


SELECT *,row_number() OVER(ORDER BY MARKS DESC) AS ROW_NUM
FROM STUDENTS;      -- IN CASE OF TIE NUMBER WILL BE ASSIGNED RANDOMLY

SELECT *,rank() OVER(ORDER BY MARKS DESC) AS RANK_FUN
FROM STUDENTS;     -- TIE RANKS WII BE SKIPED

SELECT *,dense_rank()  OVER(ORDER BY MARKS DESC) AS M
FROM STUDENTS ;     -- TIE RANKS WII NOT BE SKIPED

------------------------------------------------

SELECT *,row_number() OVER(ORDER BY MARKS ) AS ROW_NUM
FROM STUDENTS;      -- IN CASE OF TIE NUMBER WILL BE ASSIGNED RANDOMLY

SELECT *,rank() OVER(ORDER BY MARKS ) AS RANK_FUN
FROM STUDENTS;     -- TIE RANKS WII BE SKIPED

SELECT *,dense_rank()  OVER(ORDER BY MARKS ) AS M
FROM STUDENTS;

------------------------------------------------
SELECT * FROM STUDENTS ;

SELECT *,row_number() OVER(partition by SUBJECT ORDER BY MARKS DESC) AS M
FROM STUDENTS ;

SELECT *,row_number() OVER(partition by student_name ORDER BY MARKS DESC) AS M
FROM STUDENTS ;

SELECT *,RANK() OVER(partition by student_name ORDER BY MARKS DESC) AS M
FROM STUDENTS ;

SELECT *,RANK() OVER(partition by SUBJECT ORDER BY MARKS DESC) AS M
FROM STUDENTS ;

SELECT *,dense_rank() OVER(partition by SUBJECT ORDER BY MARKS DESC) AS M
FROM STUDENTS;

SELECT *,dense_rank() OVER(partition by student_name ORDER BY MARKS DESC) AS M
FROM STUDENTS;

------------------------------------------------
-- LEAD FUNCTION AND LAG 

