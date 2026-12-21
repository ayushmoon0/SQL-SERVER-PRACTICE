-- DATE:	19/DEC/26	-->	SAT

--                                   DDL TASK
--                                  ===========


--1.Create a STUDENTS table with following columns and insert the given records into the table.


--     SID        SNAME        MARKS        GRADE          DOB
--   -------    ---------    --------     --------     ------------
--      1         SURYA         82           B          1997-12-31
--      2         KAVYA         20           F          1996-09-18
--      3         ANUSHKA       98           A          1998-04-22
--      4         SHREYAS       64           C          1995-01-06
--      5         NITISH        45           D          1996-03-12  
	
	create table STUDENTS 
	(sid int, sname varchar(30), marks int, grade char(1), dob date)
	insert into STUDENTS values (1,'SURYA',82,'B', '1997-12-31',null),
													(2,'KAVYA',20,'F','1996-09-18',NULL),
													(3,'ANUSHKA',98,'A','1998-04-22',NULL),
													(4,'SHREYAS',64,'C','1995-01-06',NULL),
													(5,'NITISH',45,'D','1996-03-12',NULL)
	select * from students_DETAILS;


--2.Write a query to add a new column EMAIL into the STUDENTS table.

alter table students add email varchar(50)


--3.Write a query to increase the size of SNAME column to 20 in the STUDENTS table.

	alter TABLE STUDENTS 
	ALTER COLUMN SNAME VARCHAR(20)

	SP_HELP STUDENTS;

--4.Write a query to drop the GRADE column from the STUDENTS table.

	ALTER TABLE STUDENTS 
	DROP COLUMN GRADE

--5.Write a query to rename the column SNAME to NAME in the STUDENTS table.

	SP_RENAME 'STUDENTS.SNAME','NAME'
	

--6.Write a query to rename the table STUDENTS to STUDENTS_DETAILS.

	SP_RENAME 'STUDENTS','STUDENTS_DETAILS'


--7.Write a query to completely delete the A1 table along with its structure.

	DROP TABLE A1

--create table a1
--(
--sid int,
--sname varchar(10)
--);

--insert into a1 values(1,'surya');
--insert into a1 values(2,'anushka');

SELECT * FROM A1


--8.Write a query to remove all rows from the A2 table but keep its
--   structure for future use.
 
--    create table a2
--    (
--    sid int,
--    sname varchar(10)
--    );
 
--insert into a2 values(1,'surya');
--insert into a2 values(2,'anushka');

TRUNCATE TABLE A2
SELECT * FROM A2

--9.What are the differences between DROP, TRUNCATE and DELETE commands?

DROP :		both structure and data is deleted
TRUNCATE :		data is deleted
DELETE :		



                                  
