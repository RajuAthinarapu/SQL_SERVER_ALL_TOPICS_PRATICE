CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

INSERT INTO Departments (DeptID, DeptName) VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Sales'),
(5, 'Support'),
(6, 'Content'),
(7, 'Marketing'),
(8, 'Operations'),
(9, 'Sales'),
(10, 'Procurement'),
(11, 'HR'),
(12, 'IT'),
(13, 'Development'),
(14, 'Customer Service'),
(15, 'Content'),
(16, 'Compliance'),
(17, 'Training'),
(18, 'Security'),
(19, 'Infrastructure'),
(20, 'Data Analytics'),
(21, 'Business Intelligence'),
(22, 'HR'),
(23, 'Sales'),
(24, 'Product Management'),
(25, 'IT'),
(26, 'UX Research'),
(27, 'Content'),
(28, 'Digital Marketing'),
(29, 'HR'),
(30, 'Advertising'),
(31, 'Branding'),
(32, 'Sales Operations'),
(33, 'Key Accounts'),
(34, 'Inside Sales'),
(35, 'HR'),
(36, 'Technical Support'),
(37, 'Content'),
(38, 'System Administration'),
(39, 'Network Operations'),
(40, 'Sales'),
(41, 'IT'),
(42, 'AI Research'),
(43, 'Machine Learning'),
(44, 'Data Engineering'),
(45, 'Cyber Security'),
(46, 'Risk Management'),
(47, 'Content'),
(48, 'Sales'),
(49, 'Facility Management'),
(50, 'IT');

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT,
    ManagerID INT,
    Salary INT,
    JoiningDate DATE,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

INSERT INTO Employees VALUES
(1,'Emp1',1,NULL,80000,'2021-01-10'),
(2,'Emp2',1,1,60000,'2021-02-15'),
(3,'Emp3',1,1,55000,'2021-03-20'),
(4,'Emp4',2,NULL,70000,'2020-05-12'),
(5,'Emp5',2,4,40000,'2022-01-01'),
(6,'Emp6',2,4,42000,'2022-03-10'),
(7,'Emp7',3,NULL,90000,'2019-11-11'),
(8,'Emp8',3,7,65000,'2021-04-18'),
(9,'Emp9',3,7,62000,'2021-06-30'),
(10,'Emp10',4,NULL,75000,'2020-09-09'),
(11,'Emp11',4,10,50000,'2022-02-02'),
(12,'Emp12',4,10,48000,'2022-05-05'),
(13,'Emp13',5,NULL,68000,'2021-08-08'),
(14,'Emp14',5,13,45000,'2022-06-06'),
(15,'Emp15',5,13,43000,'2022-07-07'),
-- repeat logically
(16,'Emp16',1,1,52000,'2023-01-01'),
(17,'Emp17',1,1,51000,'2023-02-01'),
(18,'Emp18',2,4,39000,'2023-03-01'),
(19,'Emp19',3,7,61000,'2023-04-01'),
(20,'Emp20',4,10,47000,'2023-05-01'),
(21,'Emp21',5,13,42000,'2023-06-01'),
(22,'Emp22',1,1,53000,'2023-07-01'),
(23,'Emp23',2,4,41000,'2023-08-01'),
(24,'Emp24',3,7,64000,'2023-09-01'),
(25,'Emp25',4,10,46000,'2023-10-01'),
(26,'Emp26',5,13,44000,'2023-11-01'),
(27,'Emp27',1,1,56000,'2023-12-01'),
(28,'Emp28',2,4,43000,'2024-01-01'),
(29,'Emp29',3,7,66000,'2024-02-01'),
(30,'Emp30',4,10,49000,'2024-03-01'),
(31,'Emp31',5,13,45000,'2024-04-01'),
(32,'Emp32',1,1,58000,'2024-05-01'),
(33,'Emp33',2,4,40000,'2024-06-01'),
(34,'Emp34',3,7,67000,'2024-07-01'),
(35,'Emp35',4,10,50000,'2024-08-01'),
(36,'Emp36',5,13,46000,'2024-09-01'),
(37,'Emp37',1,1,59000,'2024-10-01'),
(38,'Emp38',2,4,42000,'2024-11-01'),
(39,'Emp39',3,7,68000,'2024-12-01'),
(40,'Emp40',4,10,51000,'2025-01-01'),
(41,'Emp41',5,13,47000,'2025-02-01'),
(42,'Emp42',1,1,60000,'2025-03-01'),
(43,'Emp43',2,4,44000,'2025-04-01'),
(44,'Emp44',3,7,69000,'2025-05-01'),
(45,'Emp45',4,10,52000,'2025-06-01'),
(46,'Emp46',5,13,48000,'2025-07-01'),
(47,'Emp47',1,1,61000,'2025-08-01'),
(48,'Emp48',2,4,45000,'2025-09-01'),
(49,'Emp49',3,7,70000,'2025-10-01'),
(50,'Emp50',4,10,53000,'2025-11-01');

SELECT * FROM Employees
SELECT * FROM Departments

--Fetch employees earning above department average salary.
SELECT  E.EmpID,E.EmpName ,E.Salary,A.DeptName FROM Employees E
INNER JOIN Departments A ON E.DeptID=A.DeptID
INNER JOIN (SELECT  DeptID,AVG(Salary) AVGSALARY FROM Employees GROUP BY DeptID)  D ON E.DeptID=D.DeptID
WHERE E.Salary>D.AVGSALARY
ORDER BY DeptName

--Find top 2 highest paid employees per department.
SELECT E.EmpID,E.EmpName,D.DeptName,E.Salary FROM Employees E 
INNER JOIN Departments D ON E.DeptID=D.DeptID
WHERE 2>(SELECT COUNT(DISTINCT EE.Salary) FROM Employees EE
WHERE E.DeptID=EE.DeptID AND E.Salary>EE.Salary)
ORDER BY Salary



--Show departments with more than 8 employees.
SELECT E.DeptID ,D.DeptName,count(*) as TOTALEMPLOYES FROM Employees E
JOIN Departments D ON E.DeptID=D.DeptID
GROUP BY E.DeptID,D.DeptName
HAVING COUNT(*)>8

--Find employees who don’t have a manager.
SELECT EmpID,EmpName,Salary FROM Employees
WHERE ManagerID is not null


--SELECT DEPARTMENT TOP 3 EMPLOYES BY SALARY--
SELECT *FROM
(SELECT  E.EmpName,D.DeptName,E.Salary ,-------------------------------------------------------------------------------------IMPOERTANT-------
DENSE_RANK() OVER(PARTITION BY DeptName ORDER BY Salary DESC)AS SALARYEMPLOYEE FROM Employees E
INNER JOIN Departments D ON E.DeptID=D.DeptID) RankedEmployees
WHERE SALARYEMPLOYEE<=3
ORDER BY DeptName



--Fetch 3rd highest salary overall (without LIMIT).--
SELECT EmpName,Salary FROM (SELECT  EmpName,Salary,
DENSE_RANK() OVER(ORDER BY Salary DESC) 
AS DR 
FROM Employees ) T WHERE DR=3



SELECT * FROM Departments;
SELECT * FROM Employees;
/*-Use CASE WHEN to label:
Salary > 70000 → High
50000–70000 → Medium
<50000 → Low--*/
SELECT EmpID,EmpName,Salary,
CASE
WHEN Salary>70000 THEN 'HIGH'
WHEN Salary>50000 THEN 'MEDIUM'
WHEN Salary<=50000 THEN 'LOW'
END AS GRADE
FROM Employees
ORDER BY GRADE



SELECT * FROM Departments;
SELECT * FROM Employees;

/*Write a Stored Procedure to:
Input DeptID
Output total employees & avg salary*/
ALTER PROCEDURE CHECKING_SALARY(
@DeptID VARCHAR(50) 
)
AS
BEGIN
IF @DeptID='CKECK'
BEGIN
SELECT COUNT(EmpID) AS TotalEmployees,AVG(Salary) AS AVGSalary FROM Employees
END
END

EXEC CHECKING_SALARY 'CKECK'


/*Employees earning above department average

SELECT EmpName, Salary
FROM (
    SELECT 
        EmpName,
        Salary,
        AVG(Salary) OVER (PARTITION BY DeptName) AS AvgSal
    FROM Employees
) T
WHERE Salary > AvgSal;
*/


/*
🔥 MIXED CONCEPT QUESTIONS (TOP 1%)
Use WINDOW FUNCTION + JOIN together.
Replace a subquery using a window function.
Write a transaction that:
Updates salary
Rolls back if salary < 30000
Create a VIEW for department-wise salary report.
Add an index and explain which query benefits.
*/

CREATE TABLE Employe (
    EmpID INT,
    EmpName VARCHAR(50),
    Dept VARCHAR(50),
    Salary INT
);

INSERT INTO Employe VALUES
(1,'Amit','IT',60000),
(2,'Ravi','IT',70000),
(3,'Neha','IT',70000),
(4,'Kiran','HR',50000),
(5,'Sita','HR',60000),
(6,'Mohan','HR',60000),
(7,'Rahul','Finance',80000),
(8,'Anil','Finance',90000);

--Top 2 salary per department
SELECT * FROM (SELECT *,
DENSE_RANK() OVER(PARTITION BY Dept
ORDER BY Salary DESC) AS TOPTWOSALARY
FROM Employe)  DD
WHERE TOPTWOSALARY<=2;

--Highest salary per department--
SELECT * FROM(SELECT *,RANK() OVER(PARTITION BY Dept ORDER BY Salary DESC) AS HIGHTESTsalary
FROM Employe) tt
WHERE HIGHTESTsalary=1

--3. Employees earning above department average-
SELECT * FROM(SELECT*,AVG(Salary) OVER(PARTITION BY Dept) AS DEPTavg
FROM Employe) t
WHERE Salary>DEPTavg

--4. Running salary total (department wise)-
SELECT*FROM(SELECT*,SUM(Salary) OVER(PARTITION BY Dept )AS RUNNINGsalary
FROM Employe) t

--5. 2nd highest salary overall--

SELECT * FROM (SELECT*,DENSE_RANK() OVER( ORDER BY Salary DESC) AS SEChighest
FROM Employe) r
WHERE SEChighest=2

--. Lowest salary per department--
SELECT* FROM(SELECT*,RANK() OVER(PARTITION BY Dept ORDER BY Salary ASC) AS LowestSALARY
FROM Employe) aa
WHERE LowestSALARY=1;

--7. Salary difference from department average--
SELECT * FROM (SELECT*,Salary-AVG(Salary) OVER(PARTITION BY Dept )AS ABVSALARY
FROM Employe) rr

--9. Find duplicate salaries--
SELECT * FROM(SELECT*,COUNT(*) OVER(PARTITION BY Salary) AS DUPLIC
FROM Employe)rr
WHERE DUPLIC>1




------------TRY CATCH----------TRANSCATION------------EXISTS----------VALIDATION----------
BEGIN TRY
BEGIN TRANSACTION
--update statement-------
UPDATE Employees SET Salary=Salary-1000,EmpName='Raju' WHERE EmpID=2;
----validation-----
IF EXISTS(SELECT 1 FROM Employees WHERE EmpID=2 AND Salary<30000)

COMMIT TRANSACTION
PRINT'SUCCESSFULL UPDATED N COMMITED DONE'
END TRY

BEGIN CATCH
ROLLBACK TRANSACTION
PRINT'TRANSACTION FAILED N ROLLED BACK DONE'
END CATCH

SELECT* FROM Employees;



----------------------------------------------------------TOP ADV LEVEL SQL SERVER INTERVIEW QUESTION PRATICE--------
CREATE TABLE EMPLOYES (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(30),
    Salary INT,                            ---2-----
    ManagerID INT,
    JoinDate DATE,
    CONSTRAINT FK_Employee_Manager
        FOREIGN KEY (ManagerID)
        REFERENCES Managers(ManagerID)
);


CREATE TABLE Managers (
    ManagerID INT PRIMARY KEY,
    ManagerName VARCHAR(50),               --1-----------first nrml table n data ni insert cheyali then foregin key unna table ni create n insert cheyali
    Department VARCHAR(30)
);

INSERT INTO EMPLOYES VALUES
(1,'Emp1','IT',60000,1,'2021-01-01'),
(2,'Emp2','IT',62000,1,'2021-02-01'),
(3,'Emp3','IT',65000,2,'2021-03-01'),
(4,'Emp4','IT',70000,2,'2021-04-01'),
(5,'Emp5','IT',72000,3,'2021-05-01'),

(6,'Emp6','HR',50000,6,'2020-01-01'),
(7,'Emp7','HR',52000,6,'2020-02-01'),
(8,'Emp8','HR',55000,7,'2020-03-01'),
(9,'Emp9','HR',58000,7,'2020-04-01'),
(10,'Emp10','HR',60000,8,'2020-05-01'),

(11,'Emp11','Finance',75000,11,'2019-01-01'),
(12,'Emp12','Finance',78000,11,'2019-02-01'),
(13,'Emp13','Finance',80000,12,'2019-03-01'),
(14,'Emp14','Finance',82000,12,'2019-04-01'),
(15,'Emp15','Finance',85000,13,'2019-05-01'),

(16,'Emp16','Sales',45000,16,'2022-01-01'),
(17,'Emp17','Sales',47000,16,'2022-02-01'),
(18,'Emp18','Sales',50000,17,'2022-03-01'),
(19,'Emp19','Sales',52000,17,'2022-04-01'),
(20,'Emp20','Sales',55000,18,'2022-05-01'),

(21,'Emp21','Support',40000,21,'2023-01-01'),
(22,'Emp22','Support',42000,21,'2023-02-01'),
(23,'Emp23','Support',45000,22,'2023-03-01'),
(24,'Emp24','Support',48000,22,'2023-04-01'),
(25,'Emp25','Support',50000,23,'2023-05-01'),

(26,'Emp26','IT',75000,26,'2021-06-01'),
(27,'Emp27','IT',78000,26,'2021-07-01'),
(28,'Emp28','IT',80000,27,'2021-08-01'),
(29,'Emp29','IT',82000,27,'2021-09-01'),
(30,'Emp30','IT',85000,28,'2021-10-01'),

(31,'Emp31','HR',61000,31,'2020-06-01'),
(32,'Emp32','HR',63000,31,'2020-07-01'),
(33,'Emp33','HR',65000,32,'2020-08-01'),
(34,'Emp34','HR',67000,32,'2020-09-01'),
(35,'Emp35','HR',70000,33,'2020-10-01'),

(36,'Emp36','Finance',88000,36,'2018-01-01'),
(37,'Emp37','Finance',90000,36,'2018-02-01'),
(38,'Emp38','Finance',92000,37,'2018-03-01'),
(39,'Emp39','Finance',95000,37,'2018-04-01'),
(40,'Emp40','Finance',98000,38,'2018-05-01'),

(41,'Emp41','Sales',56000,41,'2022-06-01'),
(42,'Emp42','Sales',58000,41,'2022-07-01'),
(43,'Emp43','Sales',60000,42,'2022-08-01'),
(44,'Emp44','Sales',62000,42,'2022-09-01'),
(45,'Emp45','Sales',65000,43,'2022-10-01'),

(46,'Emp46','Support',52000,46,'2023-06-01'),
(47,'Emp47','Support',54000,46,'2023-07-01'),
(48,'Emp48','Support',56000,47,'2023-08-01'),
(49,'Emp49','Support',58000,47,'2023-09-01'),
(50,'Emp50','Support',60000,48,'2023-10-01');

INSERT INTO Managers VALUES
(1,'Manager1','IT'), (2,'Manager2','IT'), (3,'Manager3','IT'), (4,'Manager4','IT'), (5,'Manager5','IT'),
(6,'Manager6','HR'), (7,'Manager7','HR'), (8,'Manager8','HR'), (9,'Manager9','HR'), (10,'Manager10','HR'),
(11,'Manager11','Finance'), (12,'Manager12','Finance'), (13,'Manager13','Finance'), (14,'Manager14','Finance'), (15,'Manager15','Finance'),
(16,'Manager16','Sales'), (17,'Manager17','Sales'), (18,'Manager18','Sales'), (19,'Manager19','Sales'), (20,'Manager20','Sales'),
(21,'Manager21','Support'), (22,'Manager22','Support'), (23,'Manager23','Support'), (24,'Manager24','Support'), (25,'Manager25','Support'),
(26,'Manager26','IT'), (27,'Manager27','IT'), (28,'Manager28','IT'), (29,'Manager29','IT'), (30,'Manager30','IT'),
(31,'Manager31','HR'), (32,'Manager32','HR'), (33,'Manager33','HR'), (34,'Manager34','HR'), (35,'Manager35','HR'),
(36,'Manager36','Finance'), (37,'Manager37','Finance'), (38,'Manager38','Finance'), (39,'Manager39','Finance'), (40,'Manager40','Finance'),
(41,'Manager41','Sales'), (42,'Manager42','Sales'), (43,'Manager43','Sales'), (44,'Manager44','Sales'), (45,'Manager45','Sales'),
(46,'Manager46','Support'), (47,'Manager47','Support'), (48,'Manager48','Support'), (49,'Manager49','Support'), (50,'Manager50','Support');



--Top 3 highest paid employees per department--



SELECT * FROM(SELECT *,DENSE_RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) AS TOP_3_HIGHEST_PAID FROM EMPLOYES) DD
WHERE TOP_3_HIGHEST_PAID<=3;


--Employees earning more than their manager--
--2nd highest salary per department-
SELECT* FROM(SELECT*,DENSE_RANK ()OVER(PARTITION BY Department ORDER BY Salary DESC) AS SEC_HIGHTEST_SALARY 
FROM EMPLOYES) DD WHERE SEC_HIGHTEST_SALARY=2;




--Employees who joined first in each department--
SELECT * FROM(SELECT *,ROW_NUMBER() OVER(PARTITION BY Department ORDER BY JoinDate) AS FIRST_JOIN FROM EMPLOYES) AS DD WHERE FIRST_JOIN=1

--Salary difference between employee and department average--
SELECT* FROM(SELECT*,Salary-AVG(Salary) OVER(PARTITION BY Department) AS AVG_SAL FROM EMPLOYES) AS CH 


--Departments where average salary > company average
SELECT EmpID,Department  FROM EMPLOYES
GROUP BY Department,EmpID
HAVING AVG(Salary)>(SELECT AVG(Salary) FROM EMPLOYES)


--Remove duplicate salaries but keep highest paid employee
SELECT * FROM(SELECT*,ROW_NUMBER() OVER(  ORDER BY Salary DESC ) AS HEIGHTST FROM EMPLOYES) AS CHECKS WHERE HEIGHTST=1;

--Running total of salaries by department (JoinDate order)--
SELECT * FROM (SELECT*,SUM(Salary) OVER(PARTITION BY Department ORDER BY JoinDate) AS RUNNIGN FROM EMPLOYES) ASS

--Employees who earn same salary as someone else---------------------------------------------------------------------------------IMPORTANT--------
SELECT* FROM EMPLOYES WHERE Salary IN(SELECT Salary FROM EMPLOYES GROUP BY Salary HAVING Count(*)>1)



--Employees without a manager

SELECT E.EmpName ,M.ManagerName 
FROM EMPLOYES E 
RIGHT JOIN Managers M ON E.ManagerID=M.ManagerID
WHERE ManagerName IS NULL;


--Rank employees company-wide by salary
SELECT* FROM (SELECT *,RANK() OVER( ORDER BY Salary DESC) AS DESR FROM EMPLOYES)AS DD



SELECT * FROM EMPLOYES;
SELECT * FROM Managers;
--Departments with more than 10 employees
SELECT Department,COUNT(*) AS COUNTEMP FROM EMPLOYES
GROUP BY Department 
HAVING COUNT(*)>9

--Employees hired in last 1 year from MAX JoinDate
--max date ante present date
--(-1) TAKES 1YR BACK
SELECT * FROM EMPLOYES
WHERE JoinDate>DATEADD(YEAR,-1,(SELECT MAX(JoinDate) AS MAX_DATE FROM EMPLOYES ));

--Top 10% Highest Earners (NTILE)
SELECT * FROM (SELECT*,NTILE(10) OVER( ORDER BY Salary) AS TENperSalary FROM EMPLOYES) AS DD WHERE TENperSalary=1;

--Employee + Department + Salary + Dept Avg + Rank
SELECT EmpName,Department,Salary,
AVG(Salary) OVER(PARTITION BY Department) AS AVG_SAL,
RANK() OVER (PARTITION BY Department ORDER BY Salary DESC) AS RANK_ORD
FROM EMPLOYES
