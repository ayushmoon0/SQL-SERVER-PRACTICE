--                                Like operator
--                               ================

--4.like operator:-like operator is used to retrieve data from database based on 
--================ specified pattern in where clause.


--   Along with like operator SQL Server provided 2 special wild card characters.
--These are having special meaning.
 
--1)% ---> string or group of characters matching(replaces 0 or 
--                                                any no of characters)

--2)_ ---> single character matching purpose(replaces 1 char)


--Syntax:-
--=======
-- select * from tablename where columnname like 'character pattern';

--------------------------------------------------------------------------------------------------------
--1.Write a query to display the employees whose ename start with 'S' 
--  from EMP table using like operator.

	select * from emp where ename like 's%'


--2.Write a query to display the employees whose ename end with 'S'
--  from EMP table using like operator.

	select * from emp where ename like '%s'


--3.Write a query to display the employees whose empno start with '76'
--  from EMP table by using like operator.

	select * from emp where empno like '76%'


--4.Write a query to display the employees whose ename contains 'M' in any position 
--  from EMP table by using like operator.

	select * from emp where ename like '%m%'


--5.Write a query to display the employees whose ename second letter is 'A' 
--  from EMP table by using like operator.

	select * from emp where ename like '_a%'


--6.Write a query to display the employees whose ename 3rd character is 'M'
--  from EMP table by using like operator.

	select * from emp where ename like '__m%'


--7.Write a query to display the employees whose names having 4 letters
--  from EMP table by using like operator.

select * from emp where ename like '____'


--8.Write a query to display the employees who are joining in the year
--  1981 from EMP table using like operator.

select * from emp where hiredate like '1981%'


--9.Write a query to display the employees whose name contains either 'AM' or 'AR' strings
--  from EMP table by using like operator.

	select * from emp where ename like '%am%' or ename like '%ar%'

 
--10.Write a query to display the employees whose names start and end with 'S'
--   from EMP table by using like operator.

	select * from emp where ename like 's%s'


--11.Write a query to display the employees whose names starting with VOWEL
--   from EMP table by using like operator.

	select * from emp where ename like 'a%' or ename like 'e%' or ename like 'i%' or ename like 'o%' or ename like 'u%'


--12.Write an SQL query to display the employees whose ename contains 'SIRISHA' 
--   from EMP555 table.[FACE TO FACE INTERVIEW ROUND QUESTION]
 
	select * from emp555 where ename like '%sirisha%'

--SQL> SELECT * FROM EMP555;

--    EMPNO          ENAME             SAL
--  --------    ----------------   -----------
--    101       SIRISHA GAYATRI       25000
--    102       GAYATRI SIRISHA       30000
--    103       ANUSHKA SHETTY        50000
--    104       ANU SIRISHA RAI       28000
--    105       SHREYAS IYER          40000




--------------------------------------------------------------------------------------------------------
--Mixed Query:-
--===========
--NOTE:-Where clause is used to filter the records in a table. And there
--===== can be only one WHERE clause in every relational databases.if we
--      want filter the data after where then we must use AND operator. 




--1.Write a query to display employees who are working as either 'MANAGER' or 'CLERK' 
--  and earning salary between 1500 and 3000 and joined in the year 1981 
--  and are not working in departments 10 or 20 from EMP table.
	select * from emp where job in ('manager','clerk') and sal between 1500 and 3000 and hiredate like '1981%'

--------------------------------------------------------------------------------------------------------
--alias names
--===========

--column aliasname: It is used to change the column heading in the final output.
--=================

--•To give column aliasname we use AS keyword.(Using AS is optional) 
 

--•To give column aliasname as multiple words,in SQL SERVER we use
-- double quotes (" ") or square brackets []

--EG:-
--===
-- sal*12 as "ann sal"

--       (OR)

-- sal*12 as [ann sal]




--1.Write an SQL query to display the first name(use alias name staff first name ),position and
--  salary of staff members where salary is greater than 50000.[TECHNICAL ROUND INTERVIEW QUESTION] 

 select First_name as [staff first name], position, salary from staff where salary>50000

--Your output should have three columns as given below

--  STAFF FIRST NAME     POSITION       SALARY



--SQL> SELECT * FROM STAFF;


--     STAFF_ID     FIRST_NAME      LAST_NAME      POSITION       SALARY
--    ----------  -------------   ------------    -----------    ---------
--         1         ANUSHKA         SHETTY        MANAGER         60000
--         2         ABHISHEK        SHARMA        DEVELOPER       48000
--         3         SHREYAS         IYER          TEAM LEAD       75000
--         4         KAVYA           PAPA          SALESMAN        51000
--         5         PREETI          ZINTA         CLERK           30000






--2.Write an SQL query to display the NAME(use alias USERNAME) and their email(use alias EMAILID) 
--  of users who have a phone number ending with '29' 
--  from the USERS1 table.[COGNIZENT TECHNICAL ROUND INTERVIEW QUESTION]                                                                                         

	select name as username, email as emailid from users1 where phone_number like '%29'

-- Your output should have 2 columns as given below

--   USERNAME      EMAILD


--SQL> SELECT * FROM USERS1;


--      USER_ID      NAME              EMAIL             PHONE_NUMBER
--     ---------  ------------   -------------------    --------------
--         1        ANUSHKA       anushka@gmail.com       9876526229
--         2        GOWTHAM       gowtham@gmail.com       9912347810
--         3        SURYA         surya@gmail.com         9988776629
--         4        KAVYA         kavya@gmail.com         9988776655




--------------------------------------------------------------------------------------------------------
--CREATE TABLE EMP555
--(
--EMPNO INT,
--ENAME VARCHAR(20),
--SAL MONEY
--);

--INSERT INTO EMP555 VALUES(101, 'SIRISHA GAYATRI', 25000);
--INSERT INTO EMP555 VALUES(102, 'GAYATRI SIRISHA', 30000);
--INSERT INTO EMP555 VALUES(103, 'ANUSHKA SHETTY',  50000);
--INSERT INTO EMP555 VALUES(104, 'ANU SIRISHA RAI', 28000);
--INSERT INTO EMP555 VALUES(105, 'SHREYAS IYER',    40000);


--CREATE TABLE STAFF
--(
--    STAFF_ID INT,
--    FIRST_NAME VARCHAR(10),
--    LAST_NAME VARCHAR(10),
--    POSITION VARCHAR(10),
--    SALARY MONEY
--);

INSERT INTO STAFF VALUES(1, 'ANUSHKA',  'SHETTY', 'MANAGER',   60000);
INSERT INTO STAFF VALUES(2, 'ABHISHEK', 'SHARMA', 'DEVELOPER', 48000);
INSERT INTO STAFF VALUES(3, 'SHREYAS',  'IYER',   'TEAM LEAD', 75000);
INSERT INTO STAFF VALUES(4, 'KAVYA',    'PAPA',   'SALESMAN',  51000);
INSERT INTO STAFF VALUES(5, 'PREETI',   'ZINTA',  'CLERK',     30000);


CREATE TABLE USERS1 
(
    USER_ID INT,
    NAME VARCHAR(15),
    EMAIL VARCHAR(20),
    PHONE_NUMBER VARCHAR(10)
);

INSERT INTO USERS1 VALUES(1, 'ANUSHKA', 'anushka@gmail.com', '9876526229');        
INSERT INTO USERS1 VALUES(2, 'GOWTHAM', 'gowtham@gmail.com', '9912347810');
INSERT INTO USERS1 VALUES(3, 'SURYA',   'surya@gmail.com',   '9988776629'); 
INSERT INTO USERS1 VALUES(4, 'KAVYA',   'kavya@gmail.com',   '9988776655');


