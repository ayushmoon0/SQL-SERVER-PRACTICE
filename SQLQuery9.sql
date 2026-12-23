--                          GROUP FUNCTIONS Task
--                       =========================

--     SQL SERVER having following group functions.
--These are

--1)max()
--2)min()
--3)avg()
--4)sum()
--5)count(*)
--6)count(columnname)

--       all group functions are operate over number of values in a 
--table column and return single value.

--------------------------------------------------------------------------------------------------------
--1.Write a query to display the total salary from emp table?

        SELECT SUM(SAL) AS TOTALSAL FROM EMP
        --SELECT * FROM EMP

--2.Write a query to display maximum salary from EMP table?

        SELECT MAX(SAL) AS MAXSAL FROM EMP

--3.Write a query to display minimum salary from EMP table? 

        SELECT MIN(SAL) AS MIN_SAL FROM EMP

--4.Write a query to display average salary from EMP table?

        SELECT AVG(SAL) AS AVG_SAL FROM EMP

--5.Write a query to display number of employees in EMP table?

        SELECT COUNT(*) AS TOTAL_EMP FROM EMP

--6.Write a query to display maximum,minimum and average salary from EMP table?

        SELECT MAX(SAL) AS MAX_SAL, MIN(SAL) AS MIN_SAL, AVG(SAL) AS AVG_SAL FROM EMP

--7.Write a query to display the total salaries of employees working in 
--  departments 10 and 30 from the EMP table.


        SELECT COUNT(*) FROM EMP WHERE DEPTNO IN(10,30)

        --SELECT * FROM EMP
--8.Write a query to display number of employees joined in the year 1981 
--  from EMP table.

        SELECT COUNT(*) FROM EMP WHERE YEAR(HIREDATE) = 1981        


--9.Write a query to display number of employees in 30 department
--   from EMP table?

        SELECT COUNT(*) FROM EMP WHERE DEPTNO=30



--Count(column name):- It counts number of not null values from a table column.
--==================       

--10.Write a query to display how many employees are getting commission
--   from EMP table?


select count(comm) from emp;

--OUTPUT:-
--=======
--  5
SELECT * FROM EMP
--------------------------------------------------------------------------------------------------------
--                                        IS NULL
--                                      ===========

--16.Write a query to display ename, sal,comm,totalsal of all the 
--   employees from emp table?

        SELECT ENAME, SAL, COMM, SAL+ISNULL(COMM, 0)  AS TOTALSAL FROM EMP
                             

--------------------------------------------------------------------------------------------------------
--                                 FUNCTIONS MCQ'S
--                                 =================

--1.Which of the following are the five built-in aggregate functions provided by SQL?

--a) COUNT, SUM, AVG, MAX, MIN	    => RIGHT

--b) SUM, AVG, MIN, MAX, MULT

--c) SUM, AVG, MULT, DIV, MIN	        

--d) SUM, AVG, MIN, MAX, ADD

--Answer:
--------------------------------------------------------------------------------------------------------
--2.Which function is used to extract a part of a string?

--a) REPLACE()

--b) SUBSTRING()        =>  RIGHT

--c) LEN()

--d) UPPER()

--Answer:
--------------------------------------------------------------------------------------------------------
--3.What is the output of the following query?

SELECT ROUND(45.953, -1), ROUND(45.936, 2);


--a) 46 and 45.94

--b) 50 and 45.93

--c) 50 and 45.94

--d) 45 and 45.93

--Answer:
--------------------------------------------------------------------------------------------------------
--4.Which function is used to find the length of a string in SQL Server?

--a) LENGTH()

--b) SIZE()

--c) LEN()      =>  RIGHT

--d) COUNT()

--Answer:
--------------------------------------------------------------------------------------------------------
--5.An Oracle table Employee has 10 rows. The BONUS column is NULL in 3 rows.
--  What do the following expressions return? (Global DA Solutions Company MCQ)
--  COUNT(*) and COUNT(BONUS) 

    SELECT COUNT(COMM) FROM EMP
    SELECT COUNT(*) FROM EMP
--a) 10 and 10

--b) 7 and 10

--c) 10 and 7           => RIGHT

--d) 7 and 7

--Answer: 
-------------------------------------------------------------------------------------------------------
--6.What is the output of the following statement?

--SELECT MAX(100,200,300,400,500,600); 

--a) 500  
   
--b) 500,600

--c) 600            =>RIGHT 
    
--d) Error

--Answer:
--------------------------------------------------------------------------------------------------------
--7.A table T_COUNT contains the following 12 values: 

--  1,2,3,32,1,1,null,24,12,null,null,32

--Predict the output of the following query?

--SELECT COUNT(*) FROM T_COUNT;

--a) 6

--b) 12      =>RIGHT      
    
--c) 9

--d) Throws exception because COUNT function doesn't work with null values

--Answer:
--------------------------------------------------------------------------------------------------------
--8.Which function is used to count the number of rows in a table?(Aditi Company Interview MCQ)

--a) COUNT(*)       => RIGHT

--b) SUM(*)

--c) ROW_COUNT()

--d) TOTAL()

--Answer: 
--------------------------------------------------------------------------------------------------------
--9.What result will the following query return?(Cognitus Company Technical Round MCQ)

--SELECT COUNT(*) FROM ORDERS WHERE DISCOUNT= NULL;
SELECT COUNT(*) FROM EMP WHERE COMM IS NULL

--a) 0              => RIGHT

--b) 1

--c) NULL

--d) Error

--Answer:
-------------------------------------------------------------------------------------------------------
--10.Which SQL function is used to return the current date and time 
--   in SQL Server?(Aditi Company Interview MCQ)

--a) SYSDATE

--b) GETDATE()          => RIGHT

--c) NOW()

--d) CURRENT_DATE()

--Answer:
--------------------------------------------------------------------------------------------------------
--11.Which group function returns the largest value in a column?

--a) MIN()

--b) SUM()

--c) MAX()              =>RIGHT

--d) COUNT()

--Answer: 
--------------------------------------------------------------------------------------------------------
--12.Which of the following is an aggregate function?

--a) LEN()

--b) COUNT(*)           =>RIGHT

--c) ISNULL()

--d) ROUND()

--Answer:
-------------------------------------------------------------------------------------------------------- 
--13.Which query returns number of rows in EMP table?

--a) SELECT SUM(*) FROM EMP;

--b) SELECT COUNT(*) FROM EMP;          =>RIGHT

--C) SELECT MAX(*) FROM EMP;

--d) SELECT AVG(*) FROM EMP;

--Answer: 
--------------------------------------------------------------------------------------------------------
--14.SELECT SUBSTRING('NARESH IT,HYDERABAD',1,9) ;

--a) NARESH            

--b) IT

--c) NARESH IT              =>RIGHT

--d) HYDERABAD

--Answer:
--------------------------------------------------------------------------------------------------------
--15.What is the output of the following query?

--SELECT ROUND (65.726, -1) 

--a) 0

--b) ERROR

--c) 726

--d) 70                 =>RIGHT

--Answer:
--------------------------------------------------------------------------------------------------------
--16.Which function is used to replace NULL values with
--   user defined value in SQL SERVER?

--a) ISNULL()           =>RIGHT

--b) SUM()

--c) COUNT()

--d) ROUND()

--Answer: 
--------------------------------------------------------------------------------------------------------
--17.Which query returns the total number of rows in the EMP table?

--a) SELECT SUM(*) FROM EMP;

--b) SELECT COUNT(*) FROM EMP;          =>RIGHT

--C) SELECT MAX(*) FROM EMP;

--d) SELECT AVG(*) FROM EMP;

--Answer: 
--------------------------------------------------------------------------------------------------------
--19.What is the output of the following query?

--SELECT CHARINDEX('R', 'ABISHEK SHERMA');

--a) 10

--b) 11

--c) 12             =>RIGHT

--d) 0

--Answer:
--------------------------------------------------------------------------------------------------------
--20.Which function is used to convert a string to uppercase in SQL?

--a) LOWER()

--b) UPPER()                =>RIGHT

--c) INITCAP()

--d) CAPITAL()

--Answer:
--------------------------------------------------------------------------------------------------------
--21.Which function is used to convert a string to lowercase in SQL?

--a) LOWER()            =>RIGHT

--b) LCASE()

--c) SMALL()

--d) DOWN()

--Answer:
--------------------------------------------------------------------------------------------------------
--22.Which of the following query display the employee names in uppercase?

--a) SELECT LOWER(ENAME) FROM EMP;

--b) SELECT UPPER(ENAME) FROM EMP;                  =>RIGHT

--c) SELECT CAPITAL(ENAME) FROM EMP;

--d) UPDATE EMP SET ENAME=UPPER(ENAME);

--Answer:
--------------------------------------------------------------------------------------------------------
--23.SELECT ROUND(678.45, -2),ROUND(123.4567, 3) FROM DUAL;

--a) 700, 123.456

--b) 600, 123.457

--c) 700, 123.457               =>RIGHT

--d) 680, 123.458

--Answer:
--------------------------------------------------------------------------------------------------------
--24.Which SQL Server function is used to extract a specific part, such as YEAR, MONTH, or DAY 
--   from a date?

--a) DATEPART()                 =>RIGHT

--b) GETDATE()

--c) ROUND()

--d) LEN()

--Answer: 
--------------------------------------------------------------------------------------------------------
--25.What is output of the below query?

--SELECT REPLACE( 'JACK AND JUE', 'J', 'BL' ) ;

--a) BLACK AND BLUE  	           =>RIGHT

--b) BLCK AND BLUE        

--c) BACK AND JUE	   

--d) None of the Above

--Answer:
--------------------------------------------------------------------------------------------------------
--26.Which function is used to convert a value from one data type to another?

--a) CAST()                         =>RIGHT

--b) CONVERT()

--c) Both A and B

--d) CHANGE()

--Answer:
--------------------------------------------------------------------------------------------------------
--27.What will ISNULL(salary, 0) do in SQL SERVER?

--a) Set all salary values to NULL

--b) Replace all NULL salary values with 0              =>RIGHT

--c) Replace all salary values with NULL

--d) Replace all 0 salary values with NULL

--Answer: 
--------------------------------------------------------------------------------------------------------
--28.Which of the following statements are true about the COUNT function?

--a) The COUNT function counts the number of rows

--b) The COUNT(*) function counts the number of rows with duplicates and NULL values

--c) The COUNT(DISTINCT) function counts the number of distinct rows

--d) All of the above               =>RIGHT

--Answer:
--------------------------------------------------------------------------------------------------------
--29.What happens when you execute the following query?

--SELECT * FROM EMP WHERE SAL= MIN(SAL);

--a) Displays the employee with the minimum salary.

--b) Displays all employees.

--c) Generates an error because aggregate functions we are not allowed to use in WHERE clause.          =>RIGHT

--d) Displays only the SAL column.

--Answer:
--------------------------------------------------------------------------------------------------------
--30.What is the output of the following query?

--SELECT CEILING(7.2), FLOOR(7.8) ;

--a) 7,8

--b) none

--c) 8,8            

--d) 8,7        =>RIGHT

--Answer:
--------------------------------------------------------------------------------------------------------
--31.Which function is used to add days,months or years to a date?

--a) DATEDIFF()

--b) DATEADD()                          =>RIGHT
SELECT HIREDATE,DATEADD(MM, 08,HIREDATE) AS [NEW HIREDATE] FROM EMP
--c) DATENAME()

--d) GETDATE()

--Answer:
--------------------------------------------------------------------------------------------------------
