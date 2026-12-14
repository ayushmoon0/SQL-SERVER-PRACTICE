--Date: 14 Dec 2026
--Monday


CREATE TABLE DEPT
(
    DEPTNO INT PRIMARY KEY,
    DNAME VARCHAR(10),
    LOC VARCHAR(10)
);


INSERT INTO DEPT VALUES(10, 'ACCOUNTING', 'NEW YORK');
INSERT INTO DEPT VALUES(20, 'RESEARCH',   'DALLAS');
INSERT INTO DEPT VALUES(30, 'SALES',      'CHICAGO');
INSERT INTO DEPT VALUES(40, 'OPERATIONS', 'BOSTON');

CREATE TABLE EMP 
(
    EMPNO INT PRIMARY KEY,
    ENAME VARCHAR(10),
    JOB VARCHAR(10),
    MGR INT,
    HIREDATE DATE,
    SAL MONEY,
    COMM MONEY,
    DEPTNO INT REFERENCES DEPT(DEPTNO)
);


INSERT INTO EMP VALUES (7369, 'SMITH',  'CLERK',     7902, '1980-12-17',  800,  NULL, 20);
INSERT INTO EMP VALUES (7499, 'ALLEN',  'SALESMAN',  7698, '1981-02-20', 1600,  300,  30);
INSERT INTO EMP VALUES (7521, 'WARD',   'SALESMAN',  7698, '1981-02-22', 1250,  500,  30);
INSERT INTO EMP VALUES (7566, 'JONES',  'MANAGER',   7839, '1981-04-02', 2975,  NULL, 20);
INSERT INTO EMP VALUES (7654, 'MARTIN', 'SALESMAN',  7698, '1981-09-28', 1250, 1400,  30);
INSERT INTO EMP VALUES (7698, 'BLAKE',  'MANAGER',   7839, '1981-05-01', 2850,  NULL, 30);
INSERT INTO EMP VALUES (7782, 'CLARK',  'MANAGER',   7839, '1981-06-09', 2450,  NULL, 10);
INSERT INTO EMP VALUES (7788, 'SCOTT',  'ANALYST',   7566, '1982-12-09', 3000,  NULL, 20);
INSERT INTO EMP VALUES (7839, 'KING',   'PRESIDENT', NULL, '1981-11-17', 5000,  NULL, 10);
INSERT INTO EMP VALUES (7844, 'TURNER', 'SALESMAN',  7698, '1981-09-08', 1500,    0,  30);
INSERT INTO EMP VALUES (7876, 'ADAMS',  'CLERK',     7788, '1983-01-12', 1100,  NULL, 20);
INSERT INTO EMP VALUES (7900, 'JAMES',  'CLERK',     7698, '1981-12-03',  950,  NULL, 30);
INSERT INTO EMP VALUES (7902, 'FORD',   'ANALYST',   7566, '1981-12-03', 3000,  NULL, 20);
INSERT INTO EMP VALUES (7934, 'MILLER', 'CLERK',     7782, '1982-01-23', 1300,  NULL, 10);

CREATE TABLE SALGRADE 
(
    GRADE INT PRIMARY KEY,
    LOSAL MONEY,
    HISAL MONEY
);


INSERT INTO SALGRADE VALUES(1,  700, 1200);
INSERT INTO SALGRADE VALUES(2, 1201, 1400);
INSERT INTO SALGRADE VALUES(3, 1401, 2000);
INSERT INTO SALGRADE VALUES(4, 2001, 3000);
INSERT INTO SALGRADE VALUES(5, 3001, 9999);



select * from emp
select * from salgrade
select * from Dept


select * from emp where job='Manager'
select * from emp where sal=3000
select * from emp where sal>2000;
select * from emp where sal>=3000
select * from emp where deptno=10
select * from emp where ename='smith'
select * from emp where job !='Clerk'

CREATE TABLE CUSTOMER123 
(
    CUSTOMER_ID INT,
    NAME VARCHAR(10),
    GENDER CHAR(1),
    PHONE VARCHAR(10),
    EMAIL VARCHAR(20),
    DISTRICT VARCHAR(10),
    STATE VARCHAR(10)
);

INSERT INTO CUSTOMER123 VALUES
(201,'SURYA','M','9876543210','surya@gmail.com','Kolar','Karnataka'),
(202,'ANUSHKA','F','9123456780','anushka@gmail.com','Kolar','Karnataka'),
(203,'GOWTHAM','M','9988776655','gowtham@gmail.com','Kolar','Karnataka'),
(204,'PRIYA','F','9012345678','priya@gmail.com','Bangalore','Karnataka'),
(205,'KIRAN','M','9001122334','kiran@gmail.com','Kolar','Karnataka'),
(206,'KAVYA','F','9345678901','kavya@gmail.com','Mysore','Karnataka');

select * from customer123;
select customer_id,name,gender,phone from CUSTOMER123 where district ='kolar'

select * from emp
select * from emp where hiredate='1980-12-17'
select * from emp where hiredate>'1981-12-31'
select * from emp where hiredate<'1981-01-01'


--LOGICAL OPERATORS AND, OR
select * from emp where job='clerk' and sal>1000
select * from emp where job='clerk' and deptno=20
select * from emp where job='clerk' or job='salesman' or job='manager'
select * from emp where deptno=20 or deptno=30 or deptno=50 or deptno=70 or deptno=90
select * from emp where sal>=2450 and sal<=3000

create table student1 
(
sno int, sname varchar(50), sub1 int , sub2 int , sub3 int
)
select * from student1
insert into student1 values (1,'SURYA', 88,76,64),
                                            (2,'KAVYA',60,38,18),
                                            (3,'PREETI',42,30,25),
                                            (4,'ANUSHKA',98,86,74)

select * from student1 where sub1>=35 and sub2>=35 and sub3>=35;
select * from student1 where sub1<35 or sub2<35 or sub3 <35;