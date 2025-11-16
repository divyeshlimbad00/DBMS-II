---------------- lab_7 --------------


-- Create the Customers table
CREATE TABLE Customers (
 Customer_id INT PRIMARY KEY,
 Customer_Name VARCHAR(250) NOT NULL,
 Email VARCHAR(50) UNIQUE
);
-- Create the Orders table
CREATE TABLE Orders (
 Order_id INT PRIMARY KEY,
 Customer_id INT,
 Order_date DATE NOT NULL,
 FOREIGN KEY (Customer_id) REFERENCES Customers(Customer_id)
);

---------------------Part – A-------------
--1. Handle Divide by Zero Error and Print message like: Error occurs that is - Divide by zero error.
BEGIN TRY
	DECLARE @A INT = 15, @B INT = 5, @RESULT INT;
	SET @RESULT = @A/@B
	PRINT @RESULT
END TRY
BEGIN CATCH
	PRINT 'CANNOT DIVISIBLE BY ZERO'
END CATCH

--2. Try to convert string to integer and handle the error using try…catch block.
BEGIN TRY
	DECLARE @S1 VARCHAR(50) = 'DIVYESH'
	SET @S1 = CAST(@S1 AS INT);
	PRINT @S1;
END TRY
BEGIN CATCH
	PRINT 'CANNOT NOT CONVERT string to integer'
END CATCH

--3. Create a procedure that prints the sum of two numbers: take both numbers as integer & handle
--exception with all error functions if any one enters string value in numbers otherwise print result.

CREATE OR ALTER PROCEDURE PR_SUM_OF_TWO_NUMBER
	@A VARCHAR(250),
	@B VARCHAR(250)
AS
BEGIN
	BEGIN TRY
		DECLARE @ANS INT;
		SET @ANS = @A + @B;
		PRINT @ANS
	END TRY
	BEGIN CATCH
		PRINT ERROR_MESSAGE()
		PRINT ERROR_STATE()
		PRINT ERROR_NUMBER()
		PRINT ERROR_SEVERITY()
		PRINT ERROR_LINE()
		PRINT ERROR_PROCEDURE()
	END CATCH
END

EXEC PR_SUM_OF_TWO_NUMBER 10,'ABC'

--4. Handle a Primary Key Violation while inserting data into customers table and print the error details
--such as the error message, error number, severity, and state.

CREATE PROCEDURE PR_PRIMARY_VIOLATION
	@CID INT,
	@CNAME VARCHAR(250),
	@CITY VARCHAR(250)
AS
BEGIN
	BEGIN TRY
		INSERT INTO Customers VALUES(@CID,@CNAME,@CITY);
	END TRY
	BEGIN CATCH
		PRINT ERROR_MESSAGE()
		PRINT ERROR_STATE()
		PRINT ERROR_NUMBER()
		PRINT ERROR_SEVERITY()
	END CATCH
END

EXEC PR_PRIMARY_VIOLATION 102,'DIVYESH','DHH'
EXEC PR_PRIMARY_VIOLATION 102,'JAVA','PHP'

--5. Throw custom exception using stored procedure which accepts Customer_id as input & that throws
--Error like no Customer_id is available in database.

CREATE PROCEDURE PR_CUSTOM_EXCEPTION
	@CID INT
AS
BEGIN
	BEGIN TRY
		IF NOT EXISTS(SELECT Customer_id FROM Customers WHERE Customer_id = @CID)
			THROW 50001,'no Customer_id is available in database',18
	END TRY
	BEGIN CATCH
		PRINT ERROR_MESSAGE()
		PRINT ERROR_STATE()
		PRINT ERROR_NUMBER()
		PRINT ERROR_SEVERITY()
	END CATCH
END

EXEC PR_CUSTOM_EXCEPTION 10

--------------------------------Part – B------------------------

--6. Handle a Foreign Key Violation while inserting data into Orders table and print appropriate error
--message.
CREATE OR ALTER PROCEDURE PR_CUSTOM_FOREIGN_KEY
	@Order_id INT,
	@Customer_id INT,
	@Order_date DATE
AS
BEGIN
	BEGIN TRY
		INSERT INTO Orders VALUES (@Order_id,@Customer_id,@Order_date)
	END TRY
	BEGIN CATCH
		PRINT ERROR_MESSAGE()
		PRINT ERROR_STATE()
		PRINT ERROR_NUMBER()
		PRINT ERROR_SEVERITY()
	END CATCH
END

EXEC PR_CUSTOM_FOREIGN_KEY 1,102,'2016-10-13'
EXEC PR_CUSTOM_FOREIGN_KEY 7,107,'2016-09-10'


SELECT * FROM Customers
SELECT * FROM Orders

--7. Throw custom exception that throws error if the data is invalid.
CREATE OR ALTER PROCEDURE PR_EXCEPTION_ERROR
	@CID INT,
	@CNAME VARCHAR(250),
	@CITY VARCHAR(250)
AS
BEGIN
	BEGIN TRY
		INSERT INTO Customers VALUES(@CID,@CNAME,@CITY);
			THROW 50010,'the data is invalid',27
	END TRY
	BEGIN CATCH
		PRINT ERROR_MESSAGE()
		PRINT ERROR_STATE()
		PRINT ERROR_NUMBER()
		PRINT ERROR_SEVERITY()
	END CATCH
END

EXEC PR_EXCEPTION_ERROR 109,'DESSFD','HD'

--8. Create a Procedure to Update Customer’s Email with Error Handling

CREATE OR ALTER PROCEDURE PR_Update_Customer_email
	@CID INT,
	@EMAIL VARCHAR(250)
AS
BEGIN
	BEGIN TRY
		UPDATE Customers
		SET EMAIL = @EMAIL
		WHERE Customer_id = @CID
	END TRY
	BEGIN CATCH
		PRINT ERROR_MESSAGE()
		PRINT ERROR_STATE()
		PRINT ERROR_NUMBER()
		PRINT ERROR_SEVERITY()
	END CATCH
END

EXEC PR_Update_Customer_email 102,'YASHHFDJSDHSFJHDFS'