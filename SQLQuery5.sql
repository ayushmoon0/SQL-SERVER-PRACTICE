                          
--                                           DML TASK
--                                         ===========

--2) Update: It is used to change data within a table.
--==========

--syntax:-
--=======
-- Update tablename set columnname=newvalue 
-- where columnname=oldvalue; 


--3) Delete:- It is used to delete rows from a table. 
--==========       

--syntax:-
--=========
--Delete from tablename;
--Delete a particular cloumn from a table
ALTER TABLE EMP6
DROP COLUMN ADDRESS 

--Delete from tablename where condition;
 
------->First command is to delete all rows

------->Second command is to delete particular rows. 

--------------------------------------------------------------------------------------------------------
SQL> SELECT * FROM EMP6;

--  EMPNO       ENAME         SAL         JOB         DEPARTMENT
--  -----     ---------     ------     ---------    -------------
--   101       SHREYAS        5000      CLERK           ADMIN
--   102       MURALI        10000      TEAM LEAD       IT  
--   103       KIRAN          6500      CLERK           ADMIN  
--   104       PALLAVI        8000      ACCOUNTANT      FINANCE 
--   105       NITISH        12000      SALESMAN        SALES
--   106       SURYA         20000      MANAGER         IT        
--   107       ANUSHKA       15000      DEVELOPER       IT 
--   108       KAVYA         12000      RECRUITER       HR  


CREATE TABLE EMP6 
(
    EMPNO INT,
    ENAME VARCHAR(10),
    SAL MONEY,
    JOB VARCHAR(10),
    DEPARTMENT VARCHAR(10)
);

INSERT INTO EMP6 VALUES 
(101, 'SHREYAS', 5000,  'CLERK',      'ADMIN'),
(102, 'MURALI',  10000, 'TEAM LEAD',  'IT'),
(103, 'KIRAN',   6500,  'CLERK',      'ADMIN'),
(104, 'PALLAVI', 8000,  'ACCOUNTANT', 'FINANCE'),
(105, 'NITISH',  12000, 'SALESMAN',   'SALES'),
(106, 'SURYA',   20000, 'MANAGER',    'IT'),
(107, 'ANUSHKA', 15000, 'DEVELOPER',  'IT'),
(108, 'KAVYA',   12000, 'RECRUITER',  'HR');
    

--.By default in SQL SERVER all DML commands are auto committed so
-- can not be cancelled

--.Execute the following command to stop auto-commit

  SET IMPLICIT_TRANSACTIONS ON
  COMMIT
  ROLLBACK

  SELECT * FROM EMP6

--------------------------------------------------------------------------------------------------------
--1.Update the salary to 7500 whose employee number is 103 in EMP6 table.

        UPDATE EMP6 SET SAL=7500 WHERE EMPNO=103

--2.Update the job to SOFTWARE and increase the salary by 3000 for the employees
--  whose names start with 'A' and end with 'A' in EMP6 table.

        UPDATE EMP6 SET JOB='SOFTWARE' , SAL=SAL + 3000 WHERE ENAME LIKE'A%A'

--3.Update the salary to 12000 for the employees whose salary is 5000
--  in EMP6 table.[FACE TO FACE INTERVIEW QUESTION]

        UPDATE EMP6 SET SAL=12000 WHERE SAL =5000

          SELECT * FROM EMP6
          ROLLBACK

--4.Write a  query to increase the salary by 20% for the employees working
--  in IT,HR departments in EMP6 table.

        UPDATE EMP6 SET SAL=SAL+SAL*0.2 WHERE DEPARTMENT IN ('IT','HR')

--5.increase salary by 1000 for all employees in EMP6 table.

        UPDATE EMP6 SET SAL=SAL+1000

--6.Update MURALI salary to 15000 in the EMP6 table.

        UPDATE EMP6 SET SAL=15000 WHERE ENAME='MURALI'

--7.Write a query to increase the salary by 15% for the employees 
--  working as SALESMAN in EMP6 table.

        UPDATE EMP6 SET SAL=SAL+SAL*0.15 WHERE JOB='SALESMAN'

--8.increase the salary by 10% for the employees whose salary is less 
--  than 10000 in EMP6 table.

        UPDATE EMP6 SET SAL=SAL+SAL*0.1 WHERE SAL<10000

--9.Add an ADDRESS column to the EMP6 table.

        ALTER TABLE EMP6
        ADD ADDRESS VARCHAR(50)
        
--Note:- In all relational databases by using update command we can also insert data
--=====  into perticular cell(existing row).


--10.Update PALLAVI address to 'HYD' in the EMP6 table.

        UPDATE EMP6 SET ADDRESS = 'HYD' WHERE ENAME='PALLAVI'

--11.Write a query to delete 105 employee salary.

        DELETE FROM EMP6 WHERE EMPNO =105

--12.Update the address to 'GUNTUR' for IT employees in EMP6 table.

        UPDATE EMP6 SET ADDRESS='GUNTUR' WHERE DEPARTMENT ='IT'

--13.Delete KAVYA record from EMP6 table.

        DELETE FROM EMP6 WHERE ENAME ='KAVYA'

--14.Delete the employees whose salary is less than 10000 from EMP6 table.

        DELETE FROM EMP6 WHERE SAL< 10000

--15.Delete all records from EMP6 table.

        DELETE FROM EMP6

        SELECT * FROM EMP6

--16.What is the command to get back the data after deleting?

        ROLLBACK
--                     (OR)

--How can we restore the data after performing the delete command?

        ROLLBACK

--17.Write an SQL query to change "Thomas" into "Michel" in the LastName column
--   in the USERS table?[SECURESPUNK Technologies Technical Round Question]

--NOTE:No need to create any table just write the query is enough.

        UPDATE  USERS SET LASTNAME='MICHEL' WHERE LASTNAME='THOMAS'

-- *
--*** What are the differences between DELETE and TRUNCATE ?(V.V.I.M.P)
-- *
        --         DELETE	                                                                     TRUNCATE
        --It is a DML command.	                                                It is a DDL command.
        --Deletes records from a table.	                                    Deletes all records from a table.
        --Supports WHERE condition.	                                        Does not support WHERE condition.
        --Can delete specific rows.	                                            Deletes all rows.
        --Logs individual row deletions.	                                    Generally uses less transaction log space.
        --Identity value is not reset.	                                        Identity value is reset to its seed value.
        --DELETE triggers are executed.	                                DELETE triggers are not executed.
        --Can be rolled back within a transaction.	                    Can also be rolled back within a SQL Server transaction.
        --Table structure remains unchanged.	                            Table structure remains unchanged.


        COMMIT