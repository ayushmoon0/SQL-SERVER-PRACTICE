--				22/Dec/2026
--					Tuesday
--                                  DATE FUNCTIONS
--                                =================

SET IMPLICIT_TRANSACTIONS ON
ROLLBACK
COMMIT
--1.Write a query to display the employees who are joining in the year 1981
--  from EMP table using datepart() function.

		select * from emp where datepart(year, hiredate) = '1981'

--2.Write a query to display the employees who are joining in the month DECEMBER
--  from EMP table by using datepart().

		select * from emp where datepart(mm, hiredate) = '12'

--3.Write a query to display the employees who are joined in 1980,1982,1984
--  from EMP table by using datepart().

		select * from emp where datepart(yy, hiredate) in('1980','1982','1984')

--4.Write a query to display the employees who are joining in JAN,MAR,DEC months
--  from EMP table by using datepart().

		select * from emp where datepart(mm, hiredate) in (1,3,12)

		select * from emp where datename(mm,hiredate) in ('January','march','december')

--5.Write a query to display the employees who are joining in 1981 DECEMBER 
--  from emp table by using datepart().

		select * from emp where datepart(yy,hiredate) = 1981 and datepart(mm,hiredate) = 12

--6.Write a query to display the employees who are joining in 1st and 4th quarter 
--  from EMP table by using datepart().

		SELECT * FROM EMP WHERE DATEPART(QQ,HIREDATE) IN (1,4)

--7.Write a query to display the employees who joined in 1st quarter of 1981
--  from EMP table by using datepart().

		SELECT * FROM EMP WHERE DATEPART(QQ,HIREDATE) = 1

--8.Write a query to display the emp-loyees who are joining on SUNDAY from EMP table.

		SELECT * FROM EMP WHERE DATENAME(DW,HIREDATE) ='SUNDAY'


--9.Write a query to display the employee who joined in leap year
--   from EMP table.

		SELECT * FROM EMP WHERE DATEPART(YY,HIREDATE) % 4 =0 OR DATEPART(YY,HIREDATE)%400=0

--10.Write a query to display employee names,hiredate and DAY of join(on which day they joined) 
--   from EMP table by using datename().

		SELECT ENAME, HIREDATE, DATENAME(DW, HIREDATE) AS [JOINED DAY] FROM EMP

--11.Write a query to find which day india got independence by using datename().

		SELECT DATENAME(DW,'1947-08-15')

--12.Write query to display the current system date and time.

		SELECT GETDATE() AS [CURRENT DATE]

--13.Write a query which is used to display employee names and also number of years 
--   those employees are working upto today's date from EMP table
--   by using datediff() function.

--syntax:
--======
--DATEDIFF(interval,start date,end date)

		SELECT ENAME, DATEDIFF(YY, HIREDATE,GETDATE()) AS [YEAR] FROM EMP
		SELECT * FROM EMP

	
