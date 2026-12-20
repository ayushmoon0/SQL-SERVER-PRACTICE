--                                       OPERATORS MCQS
--                                     ==================

--1. Which of the following statements contains an error?

--a) SELECT empid FROM emp;

--b) SELECT * FROM emp WHERE empid = 10003;

--c) SELECT empid FROM emp WHERE empid = 10006;

--d) SELECT empid WHERE empid = 1009 AND lastname = 'GELLER';


--Answer: d) SELECT empid WHERE empid = 1009 AND lastname = 'GELLER';
--------------------------------------------------------------------------------------------------------
--2.SELECT * FROM employee WHERE salary > 10000 AND dept_id = 101;


-- Which of the following fields are displayed in the output?

--a) Salary, Dept_Id	

--b) Dept_Id	

--c) Salary	

--d) All the fields of the Employee table


--Answer: d) All the fields of the Employee table
-------------------------------------------------------------------------------------------------------
--3.Which operator is used to check whether a value exists in a list of values?


--a) LIKE

--b) IN

--c) BETWEEN

--d) EXISTS


--Answer:  b) IN
--------------------------------------------------------------------------------------------------------
--4.When three or more OR conditions are combined,which operator can be used to simplify the query?

--a) LIKE

--b) BETWEEN

--c) AND OR

--d) IN


--Answer: d) IN
--------------------------------------------------------------------------------------------------------
--5.For NULL comparison purpose which operators we are used in SQL

--a) =, !=

--b) IS NULL, IS NOT NULL

--c) ==, <>

--d) IS NULL, IS EQUAL TO


--Answer: b) IS NULL, IS NOT NULL
--------------------------------------------------------------------------------------------------------
--6.The BETWEEN operator in SQLSERVER is used to:

--a) Check if a value matches a pattern

--b) Check if a value falls within a range

--c) Check if a value is NULL

--d) Concatenate two strings


--Answer: b) Check if a value falls within a range
--------------------------------------------------------------------------------------------------------
--7.What is the output of the following statement?

--  SQL> select * from emp where sal between 4000 and 2000;

--a) It returns employees who are getting salaries from 4000 to 2000

--b) It returns employees who are getting salaries from 2000 to 4000

--c) None of the above

--d) Both A and B


--Answer: c) None of the above
--------------------------------------------------------------------------------------------------------
--8.Which operator is used to search for a specified pattern in a column?

--a) GET

--b) LIKE

--c) FROM

--d) IN


--Answer: b) LIKE
--------------------------------------------------------------------------------------------------------
--9.Which SELECT query returns all rows where the employee name starts with S?

--a) select * from emp where ename ='S%';

--b) select * from emp where ename like '%S%';  

--c) select * from emp where ename like 'S%';

--d) select * from emp where ename like %S';


--Answer: c) select * from emp where ename like 'S%';
--------------------------------------------------------------------------------------------------------
--10.Which of the following SQL query will correctly return all employees whose
--   names contain 'SIRISHA' from the EMPLOYEE table?

--a) select * from employee where ename like 'SIRISHA%';

--b) select * from employee where ename like '%SIRISHA%';

--c) select * from employee where ename like 'SIRISHA';

--d) select * from employee where ename like 'S%';


--Answer: b) select * from employee where ename like '%SIRISHA%';
--------------------------------------------------------------------------------------------------------
--11.The SAL column stores the monthly salary of the employee. 
--   Which of the following query calculates the annual compensation as
--   monthly salary plus(+) a monthly bonus of 100 ?

--a) SELECT ename, sal, 12*(sal+100) FROM emp;

--b) SELECT ename, sal, (12*sal)+100 FROM emp;

--c) SELECT ename, sal+100,*12 FROM emp;

--d) NONE


--Answer: a) SELECT ename, sal, 12*(sal+100) FROM emp;
--------------------------------------------------------------------------------------------------------
--12.What is output of the following query ?

-- SELECT * FROM Cust_Db WHERE Mail_Id Like '%.com' OR Mail_Id like '%.co.in';

--a) Displays mail IDs ending with .com and .co.in

--b) Displays mail IDs ending with .com and not ending with .co.in

--c) Displays mail IDs not ending with .com and ending with co.in

--d) Error


--Answer: a) Displays mail IDs ending with .com and .co.in
--------------------------------------------------------------------------------------------------------
--13.The SQL WHERE clause is used to:

--a) Filters the columns.

--b) Filters the rows.

--c) Both A and B are correct.	

--d) Neither A nor B are correct.


--Answer: b) Filters the rows.
-------------------------------------------------------------------------------------------------------
--14.The NOT BETWEEN operator:

--a) It includes lower and upper bound values

--b) It excludes lower and upper bound values

--c) It includes lower and excludes upper bound values

--d) It excludes lower and includes upper bound values


--Answer: b) It excludes lower and upper bound values
--------------------------------------------------------------------------------------------------------
--15.The BETWEEN operator:

--a) It includes lower and upper bound values
	
--b) It excludes lower and upper bound values

--c) Both a & b

--d) None


--Answer: a) It includes lower and upper bound values
--------------------------------------------------------------------------------------------------------
--16.What is correct answer of the given query?

--Display the mail-ids that contain '@' symbol.

--a) SELECT * FROM CUSTOMER_DB WHERE MAIL_ID LIKE '%@';

--b) SELECT * FROM CUSTOMER_DB WHERE MAIL_ID LIKE '@%';

--c) SELECT * FROM CUSTOMER_DB WHERE MAIL_ID LIKE '%@%';

--d) SELECT * FROM CUSTOMER_DB WHERE MAIL_ID LIKE '__%@%__';


--Answer: c) SELECT * FROM CUSTOMER_DB WHERE MAIL_ID LIKE '%@%';
--------------------------------------------------------------------------------------------------------
--17.By using AND operator,if one condition is TRUE and another condition is FALSE then final output is

--a) TRUE

--b) FALSE


--Answer: b) FALSE
-------------------------------------------------------------------------------------------------------
--18.Which of the following query display the employees who are not getting commission?

--a) SELECT * FROM EMP WHERE COMM = NULL;

--b) SELECT * FROM EMP WHERE COMM IS NULL;

--c) SELECT * FROM EMP WHERE COMM IS NOT NULL; 

--d) All of the above


--Answer: a) SELECT * FROM EMP WHERE COMM = NULL;
--------------------------------------------------------------------------------------------------------
--19.NULL means:

--a) Zero

--b) 1

--c) -1

--d) Unknown,Unavailable, or Undefined value


--Answer: d) Unknown,Unavailable, or Undefined value