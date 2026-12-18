                          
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


--Delete from tablename where condition;
 
------->First command is to delete all rows

------->Second command is to delete particular rows. 

--------------------------------------------------------------------------------------------------------
--SQL> SELECT * FROM EMP6;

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


--CREATE TABLE EMP6 
--(
--    EMPNO INT,
--    ENAME VARCHAR(10),
--    SAL MONEY,
--    JOB VARCHAR(10),
--    DEPARTMENT VARCHAR(10)
--);

--INSERT INTO EMP6 VALUES 
--(101, 'SHREYAS', 5000,  'CLERK',      'ADMIN'),
--(102, 'MURALI',  10000, 'TEAM LEAD',  'IT'),
--(103, 'KIRAN',   6500,  'CLERK',      'ADMIN'),
--(104, 'PALLAVI', 8000,  'ACCOUNTANT', 'FINANCE'),
--(105, 'NITISH',  12000, 'SALESMAN',   'SALES'),
--(106, 'SURYA',   20000, 'MANAGER',    'IT'),
--(107, 'ANUSHKA', 15000, 'DEVELOPER',  'IT'),
--(108, 'KAVYA',   12000, 'RECRUITER',  'HR');
     



--.By default in SQL SERVER all DML commands are auto committed so
-- can not be cancelled

--.Execute the following command to stop auto-commit

--  SET IMPLICIT_TRANSACTIONS ON



--------------------------------------------------------------------------------------------------------
--1.Update the salary to 7500 whose employee number is 103 in EMP6 table.

--	update emp6 set sal=7500 where empno=103


--2.Update the job to SOFTWARE and increase the salary by 3000 for the employees
--  whose names start with 'A' and end with 'A' in EMP6 table.

--	update emp6 set job='software' , sal=sal+3000 where ename like 'a%a'


--3.Update the salary to 12000 for the employees whose salary is 5000
--  in EMP6 table.[FACE TO FACE INTERVIEW QUESTION]

--	update emp6 set sal=12000 where sal=5000;

--4.Write a  query to increase the salary by 20% for the employees working
--  in IT,HR departments in EMP6 table.
	
--	update emp6 set sal=sal+sal*20/100 where department in('it','hr')
	


--5.increase salary by 1000 for all employees in EMP6 table.

--	update emp6 set sal=sal+1000;


--6.Update MURALI salary to 15000 in the EMP6 table.

--	update emp6 set sal=15000 where ename='MURALI'


--7.Write a query to increase the salary by 15% for the employees 
--  working as SALESMAN in EMP6 table.

--	update emp6 set sal=sal+sal*15/100 where job='salesman'


--8.increase the salary by 10% for the employees whose salary is less 
--  than 10000 in EMP6 table.

--	update emp6 set sal=sal+sal*0.6 where sal<10000;


--9.Add an ADDRESS column to the EMP6 table.
	
--	alter table emp6 add  Address varchar(20);
	


--Note:- In all relational databases by using update command we can also insert data
--=====  into perticular cell(existing row).


--10.Update PALLAVI address to 'HYD' in the EMP6 table.
	
--	update emp6 set address ='HYD' where ename='Pallavi'
	

--11.Write a query to delete 105 employee salary.

--	update emp6 set sal=null where empno=105


--12.Update the address to 'GUNTUR' for IT employees in EMP6 table.
	
--	update emp6 set address='GUNTUR' where department='IT'



--13.Delete KAVYA record from EMP6 table.

--	delete from emp6 where ename='kavya'

--14.Delete the employees whose salary is less than 10000 from EMP6 table.

--	delete from emp6 where sal<10000 


--15.Delete all records from EMP6 table.
--	delete from emp6
	

--16.What is the command to get back the data after deleting?
--	rollback

--                     (OR)

--How can we restore the data after performing the delete command?
--	rollback



--17.Write an SQL query to change "Thomas" into "Michel" in the LastName column
--   in the USERS table?[SECURESPUNK Technologies Technical Round Question]

--NOTE:No need to create any table just write the query is enough.

--update users set lastname ='Michel' where lastname='Thomas'

-- *
--*** What are the differences between DELETE and TRUNCATE ?(V.V.I.M.P)
-- *





select * from emp6

  SET IMPLICIT_TRANSACTIONS ON
 INSERT INTO EMP6 VALUES  (103, 'KIRAN',   6500,  'CLERK',      'ADMIN',null)
update emp6 set sal=7500 where empno=103
update emp6 set job='software' , sal=sal+3000 where ename like 'a%a'
update emp6 set sal=12000 where sal=5000;
update emp6 set sal=sal+sal*20/100 where department in('it','hr')
update emp6 set sal=sal+1000;

update emp6 set sal=15000 where ename='MURALI'

update emp6 set sal=sal+sal*15/100 where job='salesman'
update emp6 set sal=sal+sal*0.6 where sal<10000;
alter table emp6 add  Address varchar(20);
update emp6 set address ='HYD' where ename='Pallavi'

update emp6 set sal=null where empno=105
update emp6 set address='GUNTUR' where department='IT'
rollback
delete from emp6 where ename='kavya'


delete from emp6 where sal<10000 
delete from emp6
select * from emp6

