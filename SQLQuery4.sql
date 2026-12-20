--                          1)Arithmetic operators     
--                          =======================

--•Arithmetic operators are used in number,date datatype columns.

--Note:-Arithmetic operators are used in select clause. Rarely we are using
--=====  in where clause.


--1.Write a query to display ename,sal,annsal from emp table?

		select ename, sal, sal*12 as [Annual Salary] from emp
		--									or
		--select ename, sal, sal*12 as 'Annual Salary' from emp


--2.Calculate TA,HRA,TAX and NETSAL from emp table based on
--  following conditions.

--10% on sal=>TA
--20% on sal=>HRA
--5% on sal =>TAx
--NETSAL =SAL+TA+HRA-TAX

--[TA--->Total Allowance  HRA--->House Rent Allowances   NETSAL--->Take-home Salary]

		select sal*0.1 as TA, sal*0.2 as HRA, sal*0.05 as TAX, sal+(sal*0.1)+(sal*0.2)-(sal*0.05) as NETSAL  from emp


--3.Write a query to display the all employee salaries after adding 1200 rupees.

		SELECT SAL+1200 AS SALARY FROM EMP

--4.Write a query to display the employees who are getting more than
--  30000 annsal from emp table.

		SELECT * FROM EMP WHERE SAL*12>30000

--Note:-Generally in all relational databases we are not allowed to use
--      column aliasname in where clause.



--------------------------------------------------------------------------------------------------------

SELECT * FROM ITEM;

--   ITEM_NO    ITEM_NAME      COLOR       ITEM_SIZE      PRICE      PURCHASED_DATE
--  --------   ------------  ----------   -----------   ---------   ----------------
--      1         Shirt         Red           40           500         2025-01-02
--      2         Pant          Blue          42           799         2024-11-10
--      3         Saree         Pink                      1200         2023-03-19
--      4         Chudidar      Green         38           899         2025-01-16
--      5         Lehanga       Yellow                    1500         2025-08-24
--      6         Shirt         Blue          42           550         2025-04-16
--      7         Pant          Black         40           750         2024-12-12
--      8         Saree         Black                     1300         2024-09-18
--      9         Shirt         Red           38          1200         2026-03-24


CREATE TABLE ITEM 
(
ITEM_NO INT,
ITEM_NAME VARCHAR(10),  
COLOR VARCHAR(10),  
ITEM_SIZE  INT,  
PRICE MONEY,  
PURCHASED_DATE  DATE        
);


INSERT INTO ITEM  VALUES 
(1, 'Shirt',    'Red',    40,    500, '2025-02-01'),
(2, 'Pant',     'Blue',   42,    799, '2024-11-10'),
(3, 'Saree',    'Pink',   NULL, 1200, '2023-03-19'),
(4, 'Chudidar', 'Green',  38,    899, '2025-01-16'),
(5, 'Lehanga',  'Yellow', NULL, 1500, '2025-08-24'),
(6, 'Shirt',    'Blue',   42,    550, '2025-04-16'),
(7, 'Pant',     'Black',  40,    750, '2024-12-12'),
(8, 'Saree',    'Black',  NULL, 1300, '2024-09-18'),
(9, 'Shirt',    'Red',    38,   1200, '2026-03-24');

--------------------------------------------------------------------------------------------------------
--1.Write a query to display item name,color and price of items whose price is more than
--  800 from ITEM table.

		SELECT ITEM_NAME, COLOR, PRICE FROM ITEM WHERE PRICE >800

--2.Write an SQL query to display all item details except Black color items from ITEM table.

		SELECT * FROM ITEM WHERE COLOR != 'BLACK'

--3.Write a query to display the items purchased after 2025-02-20 from ITEM table.

		SELECT * FROM ITEM WHERE PURCHASED_DATE > '2025-02-20'

--4.Write a query to display the item details whose item names are 
--  Shirt,Saree,Chudidar from ITEM table.

		SELECT * FROM ITEM WHERE ITEM_NAME IN ('SHIRT', 'SAREE','CHUDIDAR')

--5.Write a query to display the item details whose itemname is Shirt 
--  and item size is 42 from ITEM table.

	SELECT * FROM ITEM WHERE ITEM_NAME = 'SHIRT' AND ITEM_SIZE = 42

--6.Write a query to display the item details whose item name is Saree and 
--  color is pink from ITEM table .

		SELECT * FROM ITEM WHERE ITEM_NAME = 'SAREE' AND COLOR = 'PINK'

--7.Write a query to display the item details whose price between 500 and 1200 
--  from ITEM table.

		SELECT * FROM ITEM WHERE PRICE BETWEEN 500 AND 1200

--8.Write a query to display the item details where the items were purchased
--  in the year 2024 from ITEM table.

		SELECT * FROM ITEM WHERE PURCHASED_DATE BETWEEN '2024-01-01' AND '2024-12-31'

--9.Write a query to display the items where the item sizes are NULL from ITEM table.

		SELECT * FROM ITEM WHERE ITEM_SIZE IS NULL

--10.Write a query to display the items details whose itemname starts with 'S'
--   from ITEM table.

		SELECT * FROM ITEM WHERE ITEM_NAME LIKE 'S%'

--11.Write a query to display the item details whose item names are Shirt,Pant 
--   and price is greater than 1000 from ITEM table.

		SELECT * FROM ITEM WHERE ITEM_NAME IN ('SHIRT', 'PANT') AND PRICE >1000;

--12.Write a query to display the item details whose item name is Saree and
--   purchased in the year 2024 from ITEM table.

		SELECT * FROM ITEM WHERE ITEM_NAME = 'SAREE' AND PURCHASED_DATE LIKE '2024%'

--13.Write a query to display the item details whose price is not between
--   500 and 1200 from ITEM table.

		SELECT * FROM ITEM WHERE PRICE NOT BETWEEN 500 AND 1200
		--INSERT INTO ITEM (PRICE)VALUES(499)
		--DELETE FROM ITEM WHERE PRICE = 499

--14.Write a query to display the item details whose ITEM_NAME is Shirt and 
--    COLOR is 'Red' and ITEM_SIZE is 40 from ITEM table.

		SELECT * FROM ITEM WHERE ITEM_NAME ='SHIRT' AND COLOR='RED' AND ITEM_SIZE =40

--15.Write a query to display item details whose item names are Shirt,Pant and price
--   between 500 and 800 and the items are purchased in the year 2025 and
--   except Red and Black color items.

		SELECT * FROM ITEM WHERE ITEM_NAME 
		IN('SHIRT','PANT') AND PRICE BETWEEN 500 AND 800 AND PURCHASED_DATE LIKE '2025%' AND COLOR NOT IN('RED','BLACK')
