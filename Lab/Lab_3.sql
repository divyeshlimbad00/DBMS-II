CREATE TABLE Departments ( 
DepartmentID INT PRIMARY KEY, 
DepartmentName VARCHAR(100) NOT NULL UNIQUE, 
ManagerID INT NOT NULL, 
Location VARCHAR(100) NOT NULL 
); 

INSERT INTO Departments (DepartmentID, DepartmentName, ManagerID, Location) 
VALUES  
(1, 'IT', 101, 'New York'), 
(2, 'HR', 102, 'San Francisco'), 
(3, 'Finance', 103, 'Los Angeles'), 
(4, 'Admin', 104, 'Chicago'), 
(5, 'Marketing', 105, 'Miami'); 

SELECT * FROM Departments

----------------

CREATE TABLE Employee ( 
EmployeeID INT PRIMARY KEY, 
FirstName VARCHAR(100) NOT NULL, 
LastName VARCHAR(100) NOT NULL, 
DoB DATETIME NOT NULL, 
Gender VARCHAR(50) NOT NULL, 
HireDate DATETIME NOT NULL, 
DepartmentID INT NOT NULL, 
Salary DECIMAL(10, 2) NOT NULL, 
FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID) 
); 

INSERT INTO Employee (EmployeeID, FirstName, LastName, DoB, Gender, HireDate, DepartmentID, 
Salary) 
VALUES  
(101, 'John', 'Doe', '1985-04-12', 'Male', '2010-06-15', 1, 75000.00), 
(102, 'Jane', 'Smith', '1990-08-24', 'Female', '2015-03-10', 2, 60000.00), 
(103, 'Robert', 'Brown', '1982-12-05', 'Male', '2008-09-25', 3, 82000.00), 
(104, 'Emily', 'Davis', '1988-11-11', 'Female', '2012-07-18', 4, 58000.00), 
(105, 'Michael', 'Wilson', '1992-02-02', 'Male', '2018-11-30', 5, 67000.00); 

SELECT * FROM Employee

------


-- Create Projects Table 
CREATE TABLE Projects ( 
ProjectID INT PRIMARY KEY, 
ProjectName VARCHAR(100) NOT NULL, 
StartDate DATETIME NOT NULL, 
EndDate DATETIME NOT NULL, 
DepartmentID INT NOT NULL, 
FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID) 
); 

INSERT INTO Projects (ProjectID, ProjectName, StartDate, EndDate, DepartmentID) 
VALUES  
(201, 'Project Alpha', '2022-01-01', '2022-12-31', 1), 
(202, 'Project Beta', '2023-03-15', '2024-03-14', 2), 
(203, 'Project Gamma', '2021-06-01', '2022-05-31', 3), 
(204, 'Project Delta', '2020-10-10', '2021-10-09', 4), 
(205, 'Project Epsilon', '2024-04-01', '2025-03-31', 5);

SELECT * FROM Projects;




--1. Create Stored Procedure for Employee table As User enters either First Name or Last Name and based 
--on this you must give EmployeeID, DOB, Gender & Hiredate.  
CREATE OR ALTER PROCEDURE PR_EMPLOYEEDATA
	@FirstName VARCHAR(100), 
	@LastName VARCHAR(100)
AS
BEGIN
	SELECT EmployeeID, DOB, Gender,Hiredate
	FROM Employee
	WHERE FirstName=@FirstName OR LastName=@LastName
END
EXEC PR_Employee_DATA 'Jane',''

--2. Create a Procedure that will accept Department Name and based on that gives employees list who 
--belongs to that department.  
CREATE OR ALTER PROCEDURE PR_EMPLOYEEDATA
	@DepartmentName VARCHAR(100)
AS
BEGIN
	SELECT *
	FROM Departments D JOIN Employee E
	ON D.DepartmentID=E.DepartmentID
	WHERE D.DepartmentName=@DepartmentName
END

EXEC PR_EMPLOYEEDATA 'HR'

--3.  Create a Procedure that accepts Project Name & Department Name and based on that you must give 
--all the project related details.  

CREATE OR ALTER PROCEDURE PR_PROJECTDETAIL
	@ProjectName VARCHAR(100),
	@DepartmentName VARCHAR(100)
AS
BEGIN
	SELECT *
	FROM Departments D JOIN Projects P
	ON D.DepartmentName=@DepartmentName
	WHERE D.DepartmentName=@DepartmentName AND P.ProjectName=@ProjectName
END
EXEC PR_PROJECTDETAIL 'Project Alpha','HR'
--4. Create a procedure that will accepts any integer and if salary is between provided integer, then those 
--employee list comes in output.  
CREATE OR ALTER PROCEDURE PR_SALARYRANGE
	@Salary1 INT,
	@Salary2 INT
AS
BEGIN
	SELECT FirstName
	FROM Employee
	WHERE Salary BETWEEN @Salary1 AND @Salary2
END
EXEC PR_SALARYRANGE 45000,70000


--5. Create a Procedure that will accepts a date and gives all the employees who all are hired on that date.
CREATE OR ALTER PROCEDURE PR_DATE
	@HireDate DATETIME
AS
BEGIN
	SELECT *
	FROM Employee
	WHERE HireDate=@HireDate
END
EXEC PR_DATE '2012-07-18'

-----------------------------------Part – B---------------------- 

--6. Create a Procedure that accepts Gender’s first letter only and based on that employee details will be 
--served.  
CREATE OR ALTER PROCEDURE GetEmployeeByGenderInitial
    @GenderInitial CHAR(1)
AS
BEGIN
    SELECT *
    FROM Employee
    WHERE Gender LIKE @GenderInitial + '%';
END;

--7. Create a Procedure that accepts First Name or Department Name as input and based on that employee 
--data will come.  
CREATE OR ALTER PROCEDURE PR_EMPLOYEEDATA
	@FirstName VARCHAR(100),
	@DepartmentName VARCHAR(100)
AS
BEGIN
	SELECT *
	FROM Employee P JOIN Departments D
	ON P.DepartmentID=D.DepartmentID
	WHERE FirstName= @FirstName OR D.DepartmentName=@DepartmentName
END

EXEC PR_EMPLOYEEDATA 'Emily',''
EXEC PR_EMPLOYEEDATA '','HR'

--8. Create a procedure that will accepts location, if user enters a location any characters, then he/she will 
--get all the departments with all data.
CREATE OR ALTER PROCEDURE GetDepartmentsByLocation
    @Location VARCHAR(100)
AS
BEGIN
    SELECT DepartmentID, 
           DepartmentName, 
           ManagerID, 
           Location
    FROM Departments
    WHERE Location LIKE '%' + @Location + '%';
END;

-------------------------------------Part – C -------------------

--9. Create a procedure that will accepts From Date & To Date and based on that he/she will retrieve Project 
--related data.  
CREATE OR ALTER PROCEDURE GetProjectsByDateRange
    @FromDate DATETIME,
    @ToDate DATETIME
AS
BEGIN
    SELECT ProjectID, 
           ProjectName, 
           StartDate, 
           EndDate, 
           DepartmentID
    FROM Projects
    WHERE (StartDate BETWEEN @FromDate AND @ToDate)
       OR (EndDate BETWEEN @FromDate AND @ToDate)
       OR (StartDate <= @FromDate AND EndDate >= @ToDate);
END;

--10. Create a procedure in which user will enter project name & location and based on that you must 
--provide all data with Department Name, Manager Name with Project Name & Starting Ending Dates. 
CREATE OR ALTER PROCEDURE GetProjectDetailsByNameAndLocation
    @ProjectName VARCHAR(100),
    @Location VARCHAR(100)
AS
BEGIN
    SELECT P.ProjectID, 
           P.ProjectName, 
           P.StartDate, 
           P.EndDate, 
           D.DepartmentName, 
           D.ManagerID, 
           D.Location
    FROM Projects P
    INNER JOIN Departments D ON P.DepartmentID = D.DepartmentID
    WHERE P.ProjectName LIKE '%' + @ProjectName + '%'
      AND D.Location LIKE '%' + @Location + '%';
END;



