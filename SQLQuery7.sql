--                              FUNCTIONS TASK
--                            =================

--1.Write a query to display all employee names to uppercase in EMP table.

        SELECT UPPER(ENAME) AS EMP_NAME FROM EMP

--2.Write a query to display all employee names in lowercase in EMP table.

        SELECT LOWER(ENAME) AS EMP_NAME FROM EMP

--3.Update all item names to uppercase in the ITEM table.

        UPDATE ITEM SET ITEM_NAME=UPPER(ITEM_NAME) 
        SELECT * FROM ITEM

--4.Write an SQL query to display the employee name and the length of each employee name
--  from the EMP table using an appropriate string (character) function.

        SELECT ENAME, LEN(ENAME) AS NAME_LEN FROM EMP

--5.Write a query to display employees whose ename has exactly 4 characters
-- (using the LEN function).

        SELECT * FROM EMP WHERE LEN(ENAME)=4


--6.Write a query to display employees whose ename  has more than 5 characters
--  (using the LEN function).

        SELECT * FROM EMP WHERE LEN(ENAME)>5


--7.Write the output of the following left and right function queries.

--LEFT():-Used to extract the characters from the left side of a string.

--Left(string,length)


select left('GOWTHAM RAJ',7)

        --GOWTHAM

select left('HELLO',4)
        --HELL

--RIGHT():-Used to extract the characters from the right side of a string.


select right('GOWTHAM RAJ',3)
        --RAJ

select right('HELLO',3)
        --LLO


--8.Write a query to display the first 3 characters of each employee name from the EMP
--  table using the LEFT function or substring function.

        SELECT LEFT(ENAME,3) FROM EMP

--9.Write a query to display employees whose ename starts
--   with 'M' from EMP table by using LEFT() or substring() function.

        SELECT * FROM EMP WHERE SUBSTRING(ENAME,1,1)='M'


--10.Write a query to display employees whose name ends
--   with 'S' by using right() function.

        SELECT * FROM EMP WHERE RIGHT(ENAME,1)='S'


--11.Write a query to display employee records whose names start and end with
--   same letter by using left() & right()

        SELECT * FROM EMP WHERE LEFT(ENAME,1)=RIGHT(ENAME,1)


--12.Write a query to display EMPNO,ENAME and MAILID.And MAILID as employee name 
--   first 3 characters and empno last 3 digits and concatenate @tcs.com at end
--   from EMP table.

        SELECT EMPNO, ENAME, LEFT(ENAME,3)+RIGHT(EMPNO,3)+'@TCS.COM' AS MAILID FROM EMP
        


--13.Write the output of the following SUBSTRING() queries.
   

select substring('ABCDEFGH',2,3) 
        --BCD

select substring('GOWTHAM RAJ',1,7) 
        --GOWTHAM

select substring('GOWTHAM RAJ',9,3)
         --RAJ

select substring('GOWTHAM RAJ',4,4) 
        --THAM

select substring('GOWTHAM RAJ',4,1)
        --T

--14.Write a query to display the employees whose ename 2nd letter would be 'LA'
--   from emp table using substring() function.

        SELECT ENAME FROM EMP WHERE SUBSTRING(ENAME,2,2)='LA'


--15.Write a query to display employee records whose names are started with vowel 
--   by using substring() function from emp table.

        SELECT * FROM EMP WHERE SUBSTRING(ENAME,1,1) IN ('A','E','I','0','U')


--16.Write the output of the following CHARINDEX() queries.

select charindex( 'T','GOWTHAM RAJ')
        --4


select charindex('A','GOWTHAM RAJ',7)
        --10


select charindex('k','GOWTHAM RAJ')
        --0


--17.Write a query to display the first name from each player name.

       
       select SUBSTRING(PLAYER_NAME,1,CHARINDEX(' ',PLAYER_NAME)-1) FROM PLAYERS

       select SUBSTRING(PLAYER_NAME,CHARINDEX(' ',PLAYER_NAME)+1) FROM PLAYERS

SELECT * FROM PLAYERS;

--      PLAYER_ID      PLAYER_NAME
--     -----------  ------------------
--          1         ABHISHEK SHARMA
--          2         MS DHONI
--          3         SHREYAS IYER
--          4         ISHAN KISHAN




--18.Write a query to display the last name from each player name.


        SELECT PLAYER_NAME, RIGHT(PLAYER_NAME,LEN(PLAYER_NAME)- CHARINDEX(' ',PLAYER_NAME)+1) AS LAST_NAME FROM PLAYERS
 
        SELECT PLAYER_NAME, LEFT(PLAYER_NAME,CHARINDEX(' ',PLAYER_NAME)-1) AS FIRST_NAME FROM PLAYERS


--19.Write the output of the following Translate() and Replace() queries outputs.


select translate('india','in','xy'),replace('india','in','xy');
        --transalte ==> xydxa       --replace ==> xydia


select replace('JOHN','H','N') ;
        --JONN



select replace('JOHN','H','AMMERPET') ;
        --JOAMMERPETN


select translate('ABCDEF','FEDCBA','123456') ;
        --654321


select replace('A B C',' ','india');
        --AindiaBindiaC

--------------------------------------------------------------------------------------------------------
CREATE TABLE PLAYERS
(
    PLAYER_ID INT,
    PLAYER_NAME VARCHAR(20)
);

INSERT INTO PLAYERS VALUES
(1, 'ABHISHEK SHARMA'),
(2, 'MS DHONI'),
(3, 'SHREYAS IYER'),
(4, 'ISHAN KISHAN');




