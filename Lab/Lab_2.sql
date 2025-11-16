-- Create Department Table 
CREATE TABLE Department ( 
DepartmentID INT PRIMARY KEY, 
DepartmentName VARCHAR(100) NOT NULL UNIQUE 
);


-- Create Designation Table 
CREATE TABLE Designation ( 
DesignationID INT PRIMARY KEY, 
DesignationName VARCHAR(100) NOT NULL UNIQUE 
);


-- Create Person Table 
CREATE TABLE Person ( 
PersonID INT PRIMARY KEY IDENTITY(101,1), 
FirstName VARCHAR(100) NOT NULL, 
LastName VARCHAR(100) NOT NULL, 
Salary DECIMAL(8, 2) NOT NULL, 
JoiningDate DATETIME NOT NULL, 
DepartmentID INT NULL, 
DesignationID INT NULL, 
FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID), 
FOREIGN KEY (DesignationID) REFERENCES Designation(DesignationID) 
); 

-------------------------------------------TABLE-Department---------------------------------------
--------------------------------------------------------------------------------------------------

--INSERT PROCEDURE

CREATE OR ALTER PROCEDURE PR_Department_INSERT
	@DepartmentID INT,
	@DepartmentName VARCHAR(50)
AS
BEGIN
	INSERT INTO Department
	(DepartmentID,DepartmentName)
	VALUES 
	(@DepartmentID , @DepartmentName)
END
	EXEC PR_Department_INSERT 1,'Admin'
	EXEC PR_Department_INSERT 2,'IT'
	EXEC PR_Department_INSERT 3,'HR'
	EXEC PR_Department_INSERT 4,'Account'

	SELECT * FROM Department
	----------------------------------------------------
	--DELETE PROCEDURE

	CREATE OR ALTER PROCEDURE PR_Department_DELETE
	@DepartmentID INT
AS
BEGIN
	DELETE FROM Department
	WHERE DepartmentID=@DepartmentID
END

	EXEC PR_Department_DELETE 2
-----------------------------------------------------------
	--UPDATE PROCEDURE

CREATE OR ALTER PROCEDURE PR_Department_UPDATE
	@DepartmentID INT,
	@DepartmentName varchar(100)
AS 
BEGIN
	UPDATE Department
	SET DepartmentName=@DepartmentName
	WHERE DepartmentID=@DepartmentID
END

EXEC PR_Department_UPDATE 1,'CIVIL'
	--------------------------------TABLE-Designation----------------------------------------
	------------------------------------------------------------------------

	--INSERT PROCEDURE

CREATE OR ALTER PROCEDURE PR_Designation_INSERT
	@DesignationID INT,
	@DesignationName VARCHAR(50)
AS
BEGIN
	INSERT INTO Designation
	(DesignationID,DesignationName)
	VALUES 
	(@DesignationID , @DesignationName)
END

	EXEC PR_Designation_INSERT 11,'Jobber'
	EXEC PR_Designation_INSERT 12,'Welder'
	EXEC PR_Designation_INSERT 13,'Clerk'
	EXEC PR_Designation_INSERT 14,'Manager'
	EXEC PR_Designation_INSERT 15,'CEO'

	SELECT * FROM Designation

	-------------------------------------------
	--DELETE PROCEDURE

CREATE OR ALTER PROCEDURE PR_Designation_DELETE
	@DesignationID INT
AS
BEGIN
	DELETE FROM Designation
	WHERE DesignationID=@DesignationID
END

	EXEC PR_Designation_DELETE 15
	------------------------------------
	--UPDATE PROCEDURE

CREATE OR ALTER PROCEDURE PR_Designation_UPDATE
	@DesignationID INT,
	@DesignationName varchar(100)
AS 
BEGIN
	UPDATE Designation
	SET DesignationName=@DesignationName
	WHERE DesignationID=@DesignationID
END

EXEC PR_Designation_UPDATE 14,'WORKER'

	--------------------------------------------------TABLE-Person-------------------------------------
	----------------------------------------------------------------------------------------------------

	--INSERT PROCEDURE

CREATE OR ALTER PROCEDURE PR_Person_INSERT
	@Firstname VARCHAR(100),
	@Lastname VARCHAR(100),
	@Salary Decimal (8,2),
	@JoiningDate Datetime,
	@DepartmentID INT,
	@DesignationID INT
AS
BEGIN
	INSERT INTO Person
	(Firstname, Lastname,Salary,JoiningDate,DepartmentID,DesignationID)
	VALUES 
	(@Firstname , @Lastname,@Salary,@JoiningDate,@DepartmentID,@DesignationID)
END

EXEC PR_Person_INSERT 'Rahul','Anshu',56000,'1990-01-01',1,12
EXEC PR_Person_INSERT 'Hardik','Hinsu',18000,'1990-09-25',2,11
EXEC PR_Person_INSERT 'Bhavin','Kamani',25000,'1991-05-14',NULL,11
EXEC PR_Person_INSERT 'Bhoomi','Patel',39000,'2014-02-20',1,13
EXEC PR_Person_INSERT 'Rohit','Rajgor',17000,'1990-07-23',2,15
EXEC PR_Person_INSERT 'Priya','Mehta',25000,'1990-10-18',2,NULL
EXEC PR_Person_INSERT 'Neha','Trivedi',18000,'2014-02-20',3,15

SELECT * FROM Person
------------------------------
	---DELETE PROCEDURE

CREATE OR ALTER PROCEDURE PR_Person_DELETE
	@PersonID INT
AS
BEGIN
	DELETE FROM Person
	WHERE PersonID=@PersonID
END

EXEC PR_Person_DELETE 104

	------------------------------------
	--UPDATE PROCEDURE

CREATE OR ALTER PROCEDURE PR_Person_UPDATE
	@PersonID INT,
	@FirstName varchar(100)
AS 
BEGIN
	UPDATE Person
	SET FirstName=@FirstName
	WHERE PersonID=@PersonID
END

EXEC PR_Person_UPDATE 106,'om'


----------------------------------------------------------------------

--2:Department, Designation & Person Table’s SELECTBYPRIMARYKEY 

CREATE OR ALTER PROCEDURE PR_Department_SELECTBYPRIMARYKEY
	@DepartmentID INT
AS
BEGIN
	SELECT * 
	FROM Department
	WHERE DepartmentID = @DepartmentID
END

EXEC PR_Department_SELECTBYPRIMARYKEY 1
--------------------------------
CREATE OR ALTER PROCEDURE PR_Designation_SELECTBYPRIMARYKEY
	@DesignationID INT
AS
BEGIN
	SELECT * 
	FROM Designation
	WHERE DesignationID = @DesignationID
END

EXEC PR_Designation_SELECTBYPRIMARYKEY 15

-------------------------------
CREATE OR ALTER PROCEDURE PR_Person_SELECTBYPRIMARYKEY
	@PersonID INT
AS
BEGIN
	SELECT * 
	FROM Person
	WHERE PersonID = @PersonID
END

EXEC PR_Person_SELECTBYPRIMARYKEY 101
-----------------------------------------------------------------------------------------------------
--3. Department, Designation & Person Table’s (If foreign key is available then do write join and take 
--columns on select list) 

CREATE OR ALTER PROCEDURE PR_SELECTALL
AS
BEGIN
	SELECT *
	FROM Person P JOIN Department D
		ON P.DepartmentID=D.DepartmentID
	JOIN Designation G
		ON P.DesignationID=G.DesignationID
END

EXEC PR_SELECTALL


-- 4. Create a Procedure that shows details of the first 3 persons. 
CREATE OR ALTER PROCEDURE PR_SELECTTOPTHREE
AS
BEGIN
	SELECT TOP 3 *
	FROM Person P JOIN Department D
		ON P.DepartmentID=D.DepartmentID
	JOIN Designation G
		ON P.DesignationID=G.DesignationID
END

EXEC PR_SELECTTOPTHREE


------------------------------Part – B --------------------------------------------------

--5. Create a Procedure that takes the department name as input and returns a table with all workers 
--working in that department. 
CREATE OR ALTER PROCEDURE PR_DEPARTMENTDATA
	@DepartmentName VARCHAR(100)
AS
BEGIN
	SELECT * 
	FROM Person P JOIN Department D
	ON P.DepartmentID=D.DepartmentID
	WHERE D.DepartmentName=@DepartmentName
END;
EXEC PR_DEPARTMENTDATA 'Admin'

--6. Create Procedure that takes department name & designation name as input and returns a table with 
--worker’s first name, salary, joining date & department name.
CREATE OR ALTER PROCEDURE PR_WORKERDATA
	@DepartmentName VARCHAR(100),
	@DesignationName VARCHAR(100)

AS
BEGIN
	SELECT P.FirstName,P.Salary,P.JoiningDate,D.DepartmentName
	FROM Person P JOIN Department D
		ON P.DepartmentID=D.DepartmentID
	JOIN Designation G
		ON P.DesignationID=G.DesignationID
	WHERE DepartmentName=@DepartmentName AND DesignationName=@DesignationName 
END

EXEC PR_WORKERDATA 'IT','CEO'

--7. Create a Procedure that takes the first name as an input parameter and display all the details of the 
--worker with their department & designation name. 
CREATE OR ALTER PROCEDURE PR_ALLDATA
	@FirstName VARCHAR(100)
AS
BEGIN
	SELECT *
	FROM Person P JOIN Department D
		ON P.DepartmentID=D.DepartmentID
	JOIN Designation G
		ON P.DesignationID=G.DesignationID
	WHERE FirstName=@FirstName
END

EXEC PR_ALLDATA 'Rahul'
--8. Create Procedure which displays department wise maximum, minimum & total salaries. 
CREATE OR ALTER PROCEDURE PR_MINMAXTOTALSALARY
AS
BEGIN
	SELECT D.DEPARTMENTNAME,
			MAX(P.SALARY) AS MAX_SALARY,
			MIN(P.SALARY) AS MIN_SALARY,
			SUM(P.SALARY) AS TOTAL_SALARY
	FROM Person P JOIN Department D
		ON P.DepartmentID=D.DepartmentID
	GROUP BY D.DepartmentName
END
EXEC PR_MINMAXTOTALSALARY
--9. Create Procedure which displays designation wise average & total salaries.
CREATE OR ALTER PROCEDURE PR_AVGTOTALSALARY
AS
BEGIN
	SELECT g.DesignationName,
			MAX(P.SALARY) AS MAX_SALARY,
			MIN(P.SALARY) AS MIN_SALARY,
			SUM(P.SALARY) AS TOTAL_SALARY
	FROM Person P JOIN Designation G
		ON P.DesignationID=G.DesignationID
	GROUP BY g.DesignationName
END;
EXEC PR_AVGTOTALSALARY

---------------------------------------Part – C -------------------------------------

--10. Create Procedure that Accepts Department Name and Returns Person Count. 
CREATE OR ALTER PROCEDURE PR_PERSON_DEPTCOUNT
	@DepartmentName VARCHAR(100)
AS
BEGIN
	SELECT COUNT(P.PersonID)
	FROM Person P JOIN Department D
		ON P.DepartmentID=D.DepartmentID 
	WHERE DepartmentName=@DepartmentName
END
EXEC PR_PERSON_DEPTCOUNT 'IT'

--11. Create a procedure that takes a salary value as input and returns all workers with a salary greater than 
--input salary value along with their department and designation details. 
CREATE OR ALTER PROCEDURE PR_GREATERSALARY
	@Salary INT
AS
BEGIN
	SELECT *
	FROM Person P JOIN Department D
		ON P.DepartmentID=D.DepartmentID
	JOIN Designation G
		ON P.DesignationID=G.DesignationID
	WHERE P.Salary>@Salary
END

EXEC PR_GREATERSALARY 15000
--12. Create a procedure to find the department(s) with the highest total salary among all departments. 
CREATE OR ALTER PROCEDURE PR_DEPARTMENT_HIGHESTTOTALSALARY
AS
BEGIN
	SELECT  
           DepartmentName,
           SUM(Salary) AS TotalSalary
    FROM Person
    INNER JOIN Department ON Person.DepartmentID = Department.DepartmentID
    GROUP BY DepartmentName
    HAVING SUM(Salary) = (SELECT MAX(TotalSalary)
                          FROM (SELECT SUM(Salary) AS TotalSalary
                                FROM Person
                                GROUP BY DepartmentID) AS DeptSalaries);
END
EXEC PR_DEPARTMENT_HIGHESTTOTALSALARY;
SELECT * FROM Person;
