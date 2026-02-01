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
SELECT EmpName,DeptName,Salary FROM
(SELECT  E.EmpName,D.DeptName,E.Salary ,
DENSE_RANK() OVER(PARTITION BY DeptName ORDER BY Salary DESC)AS SALARYEMPLOYEE FROM Employees E
INNER JOIN Departments D ON E.DeptID=D.DeptID) RankedEmployees
WHERE SALARYEMPLOYEE<=3
ORDER BY DeptName,EmpName,Salary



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
SELECT EmpID,EmpName,
CASE
WHEN Salary>70000 THEN 'HIGH'
WHEN Salary>50000 THEN 'MEDIUM'
WHEN Salary<50000 THEN 'LOW'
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
UPDATE Employees SET Salary=Salary-10000,EmpName='Raju' WHERE EmpID=2;
----validation-----
IF EXISTS(SELECT 1 FROM Employees WHERE EmpID=2 AND Salary<30000)

COMMIT TRANSACTION
PRINT'SUCCESSFULL UPDATED N COMMITED DONE'
END TRY

BEGIN CATCH
ROLLBACK TRANSACTION
PRINT'TRANSACTION FAILED N ROLLED BACK DONE'
END CATCH


SELECT*FROM Employees







