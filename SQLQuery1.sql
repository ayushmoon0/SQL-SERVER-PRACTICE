--                                                DDL & DML
--                                              ============

--Topics:DDL(create),DML(insert)


--1.Create a STUDENT table with the following columns:

-------> SID

-------> SNAME

-------> GENDER

-------> FEE

-------> DOB
--		create table STUDENT
--		(sid INT, sname VARCHAR(30),gender CHAR(5),fees MONEY, dob DATE)


--2.What is the command to view the structure of the STUDENT table.

--		SP_HELP STUDENT


--3.insert the following records into the STUDENT table.

--   SID        SNAME        GENDER          FEE           DOB
-- -------    ----------    ---------     ---------    ------------
--    1         SURYA          M            30000       1999-12-31
--    2         ANUSHKA        F            35000       1998-04-12
--    3         KAVYA          F            28000       1999-09-12
--    4         SHREYAS        M            40000       1996-01-08
--    5         PREETHI        F            45000       1998-12-16
       
--insert into student values 
--	(1,'surya','m',30000,'1999-12-31'),
--										(2,'anushka','f',35000,'1998-04-12'),
--										(3,'kavya','f',28000,'1996-01-08'),
--										(4,'shreyas','m',40000,'1996-01-08'),
--										(5,'preethi','f',45000,'1998-12-16')


--4.Write a query to insert a new student record with the NAME 'KIRAN' 
--  and a FEE of 50000 into the STUDENT table.

--	insert into student values (6,'kiran','m',50000,'1998-12-23');


--5.Write a query to display all the records from the STUDENT table.

--	SELECT * FROM STUDENT

--6.Create a table named PRODUCT with columns PID,PNAME,CATEGORY,PRICE and insert the
--  records as below.


--     PID	 PNAME   	CATEGORY	 PRICE
--    -----     ----------     --------------    ---------
--      1  	LAPTOP	       ELECTRONICS	 50000
--      2	        MOBILE	       ELECTRONICS	 20000
--      3	        CHAIR	       FURNITURE	  5000
--      4         SOFA           FURNITURE         25000
--      5	        FRIDGE	       APPLIANCES	 30000

--create table product 
--(pid int, pname varchar(30), category varchar(50), price money)

--insert into product values (1,'laptop','electronics',50000),
--										(2,'mobile','electronics',20000),
--										(3,'chair','furniture',5000),
--										(4,'sofa','furniture',25000),
--										(5,'fridge','appliances',30000)



--7.Write a query to display product names and categories from PRODUCT table?

--	select pname, category from product


--8.Write a query to display product names,categories and prices from PRODUCT table?
--		select pname,category, price from product


-------------------------------------------------------------------------------------------------------
--1.What is DATABASE?

--Database is a place where we can store structured collection
--of interrelated data.

--------------------------------------------------------------------------------------------------------
--2.What is SQL?

--  SQL is structured query language.in sql we are writing queries.
--with the help of queries we are communicating with the database.

 
--------------------------------------------------------------------------------------------------------
--3.What are DDL commands?What is the purpose of create command?

--• DDL stands for Data Definition Language

--• DDL command are used to define structure of the table.

--• The following are the DDL commands.

--1)Create                   
--2)Alter
--3)Drop                                    
--4)Truncate


--1)Create:- create command is used to create database objects like tables, 
--=========   views,sequences,indexes,procedures,functions.....etc


--Creating a table:-
--=================
--syntax:-
--========
--create table tablename
--(
--columnname1 datatype(size),
--columnname2 datatype(size),
--........................
--);


-------------------------------------------------------------------------------------------------------
--4.What are DML commands?

--• DML stands for Data Manipulation Language.

--• DML commands are used to manipulate data in a table.

--• Simply in DML all operations we are performing on data.

--• The following are the DML commands.

--1.Insert
--2.Update
--3.Delete
--4.Merge 



--1)insert: It is used to insert data into a table.
--========

--Method1:-
--========
--insert into tablename values(value1,value2,.......);


--Method2:-(Multiple rows)
--========

--syntax:-
--=======
--insert into tablename values(value1,value2,....),(value1,value2,....),(value1,value2,....);



--Method3(Skipping columns):-in first 2 methods we need to provide values for
--=========================  all the columns then only record is inserted.


--•For EG 10 columns are there i am interested to give values for only 3
-- columns then we are using Skipping column method.

--syntax:-
--=======
--insert into tablename(col1,col2....)values(value1,value2....);

--ex: 
--insert into product (category, price) values ('fashion',30000)




--2nd Document

--CREATE TABLE CUSTOMER123 
--(
--    CUSTOMER_ID INT,
--    NAME VARCHAR(10),
--    GENDER CHAR(1),
--    PHONE VARCHAR(10),
--    EMAIL VARCHAR(20),
--    DISTRICT VARCHAR(10),
--    STATE VARCHAR(10)
--);


--INSERT INTO CUSTOMER123 VALUES
--(201,'SURYA','M','9876543210','surya@gmail.com','Kolar','Karnataka'),
--(202,'ANUSHKA','F','9123456780','anushka@gmail.com','Kolar','Karnataka'),
--(203,'GOWTHAM','M','9988776655','gowtham@gmail.com','Kolar','Karnataka'),
--(204,'PRIYA','F','9012345678','priya@gmail.com','Bangalore','Karnataka'),
--(205,'KIRAN','M','9001122334','kiran@gmail.com','Kolar','Karnataka'),
--(206,'KAVYA','F','9345678901','kavya@gmail.com','Mysore','Karnataka');


--CREATE TABLE DEPT
--(
--    DEPTNO INT PRIMARY KEY,
--    DNAME VARCHAR(10),
--    LOC VARCHAR(10)
--);


--INSERT INTO DEPT VALUES(10, 'ACCOUNTING', 'NEW YORK');
--INSERT INTO DEPT VALUES(20, 'RESEARCH',   'DALLAS');
--INSERT INTO DEPT VALUES(30, 'SALES',      'CHICAGO');
--INSERT INTO DEPT VALUES(40, 'OPERATIONS', 'BOSTON');

--CREATE TABLE EMP 
--(
--    EMPNO INT PRIMARY KEY,
--    ENAME VARCHAR(10),
--    JOB VARCHAR(10),
--    MGR INT,
--    HIREDATE DATE,
--    SAL MONEY,
--    COMM MONEY,
--    DEPTNO INT REFERENCES DEPT(DEPTNO)
--);


--INSERT INTO EMP VALUES (7369, 'SMITH',  'CLERK',     7902, '1980-12-17',  800,  NULL, 20);
--INSERT INTO EMP VALUES (7499, 'ALLEN',  'SALESMAN',  7698, '1981-02-20', 1600,  300,  30);
--INSERT INTO EMP VALUES (7521, 'WARD',   'SALESMAN',  7698, '1981-02-22', 1250,  500,  30);
--INSERT INTO EMP VALUES (7566, 'JONES',  'MANAGER',   7839, '1981-04-02', 2975,  NULL, 20);
--INSERT INTO EMP VALUES (7654, 'MARTIN', 'SALESMAN',  7698, '1981-09-28', 1250, 1400,  30);
--INSERT INTO EMP VALUES (7698, 'BLAKE',  'MANAGER',   7839, '1981-05-01', 2850,  NULL, 30);
--INSERT INTO EMP VALUES (7782, 'CLARK',  'MANAGER',   7839, '1981-06-09', 2450,  NULL, 10);
--INSERT INTO EMP VALUES (7788, 'SCOTT',  'ANALYST',   7566, '1982-12-09', 3000,  NULL, 20);
--INSERT INTO EMP VALUES (7839, 'KING',   'PRESIDENT', NULL, '1981-11-17', 5000,  NULL, 10);
--INSERT INTO EMP VALUES (7844, 'TURNER', 'SALESMAN',  7698, '1981-09-08', 1500,    0,  30);
--INSERT INTO EMP VALUES (7876, 'ADAMS',  'CLERK',     7788, '1983-01-12', 1100,  NULL, 20);
--INSERT INTO EMP VALUES (7900, 'JAMES',  'CLERK',     7698, '1981-12-03',  950,  NULL, 30);
--INSERT INTO EMP VALUES (7902, 'FORD',   'ANALYST',   7566, '1981-12-03', 3000,  NULL, 20);
--INSERT INTO EMP VALUES (7934, 'MILLER', 'CLERK',     7782, '1982-01-23', 1300,  NULL, 10);

--CREATE TABLE SALGRADE 
--(
--    GRADE INT PRIMARY KEY,
--    LOSAL MONEY,
--    HISAL MONEY
--);


--INSERT INTO SALGRADE VALUES(1,  700, 1200);
--INSERT INTO SALGRADE VALUES(2, 1201, 1400);
--INSERT INTO SALGRADE VALUES(3, 1401, 2000);
--INSERT INTO SALGRADE VALUES(4, 2001, 3000);
--INSERT INTO SALGRADE VALUES(5, 3001, 9999);


--select * from emp where job='manager'
--select * from emp where sal=3000;
--select * from emp where sal>2000;
--select * from emp where sal>=3000;
--select * from emp where deptno=10

--select * from emp where ename='smith'
--select * from emp where job<>'clerk';

--select customer_id, name, gender, phone from customer123 where district='kolar'

--select * from emp where hiredate='1980-12-17'
--select * from emp where hiredate>'1981-12-31'
--select * from emp where hiredate<'1981-01-01'

--select * from emp where job='clerk' and sal>1000;
--select * from emp where job='clerk' and deptno=20
--select * from emp where job='clerk' or job='salesman' or job='manager'
--select * from emp where deptno in(20,30,50,70,90)
--select * from emp where sal between 2450 and 3000


--create table student1
--(sno int, sname varchar(30), sub1 int, sub2 int, sub3 int)

--insert into student1 values(1,'surya',88,76,64),
--                                          (2,'kavya',60,38,18),
--                                          (3,'preeti',42,30,25),
--                                          (4,'anushka',98,86,74)
--select * from student1

--select * from student1 where sub1>=35 and sub2>=35 and sub3>=35;
--select * from student1 where sub1<35 or sub2<35 or sub3<35