--                                SPECIAL OPERATORS
--                              ====================

--TOPICS: SPECIAL OPERATORS (IN, NOT IN, BETWEEN, NOT BETWEEN, IS NULL, IS NOT NULL) 
        

--1.In:- It is used to pick the values one by one
--=====        from list of values.
 

--        We can also use in operator in place of OR operator.
--when we are retrieving multiple values from the same column.
--in this case In operator performance is very high compare to
--OR operator.
 

--•it avoids writing multiple equality conditions using OR operator.


--Syntax:- 
--=======
--select * from table name
--where columnname in(list of values);



--1.Write a query to display the employees who are working in 20,30,50,70,90 departments
--  from EMP table by using in operator. 


--	select * from emp where deptno in(20,30,50,70,90)


--2.Write a query to display the employees whose employee names are 
--  SMITH,JONES,MARTIN from EMP table.

--	select * from emp where ename in('smith', 'jones','martin')


--3.Write a query to display the employees whose employee numbers are 
--  7902,7788,7900 from EMP table.

	

--4.Write a query to display the employees whose salaries are 1250,3000,5000
--  from EMP table.

--	select * from emp where sal in(1250,3000,5000)


--5.Write a query to display the employees except MANAGER and CLERK 
--  from EMP table by using not in operator.

--	select * from emp where job not in('manager','clerk')


--6.Write a query to display the employees who are working in other than 10,20
--  departments from EMP table by using not in operator.

--	select * from emp where deptno not in(10,20)


--------------------------------------------------------------------------------------------------------
--                        2.Between And operator
--                        ======================

--2)Between:-This operator is used to retrieve range of values from a table column.
--========== This operator is also called as between.... and operator.


--Syntax:- 
--========
--Select * from tablename 
--where columnname between lowvalue and highvalue;



--1.Write a query to display the employees who are getting salary 
--         between 2000 to 5000 from EMP table. 
           
	  
--	select * from emp where sal between 2000 and 5000


--2.Write a query to display the employees who are getting salary 
--        not between 2000 to 5000 from EMP table.
              
--	select * from emp where sal not between 2000 and 5000


 
--3.Write a query to display the employees who joined in 1982 from EMP table.

	
--	select * from emp where hiredate between '1982-01-01' and '1982-12-31'


--4.Write a query to display the employees except joined in 1981 from EMP table.

--	select * from emp where hiredate not between '1981-01-01' and '1981-12-31'


-- *
--*5* What is the output of the following statement?
-- *
--    select * from emp where sal between 4000 and 2000;

--a) it returns who are getting the salaries from 4000 to 2000

--b) it returns who are getting the salaries from 2000 to 4000

--c) None of the above

--d) Both A and B


--Answer: c) None of the above

--------------------------------------------------------------------------------------------------------
--                            3.is null and is not null
--                            ==========================

--3) Is null, is not null:- These two operators use in where clause only.
--========================= These two operators are used to test weather a column
--                          having null values or not.


--•For null comparision we must use is null or is not null operators. 
-- don't use = operator.


--Syntax:-
--========
-- select * from tablename where columnname is null;


--Syntax:-
--=======
-- select * from tablename where columnname is not null;


   
--1.Write a query to display the employees who are not getting commission
--  from EMP table. 

--	select * from emp where comm is null


--2.Write a query to display the employees who are getting commission
--   from EMP table.

--	select * from emp where comm is not null


--3.Write a query to display the employee record who are not having the manager
--  from EMP table?

--                          (OR)

--  Write a query to display which Employee has No BOSS?

--	select * from emp where mgr is null


--------------------------------------------------------------------------------------------------------
--Mixed queries:-
--=============

--13.Write a query to display the employees who are working as MANAGERs
--   in 20,30 departments from EMP table.

--	select * from emp where job='manager' and deptno in(20,30)


--14.Write a query to display employee records who joined in 1981 and are 
--   working in the department 30 from EMP table. 

--	select * from emp where hiredate between '1981-01-01' and '1981-12-31' and deptno=30
	
