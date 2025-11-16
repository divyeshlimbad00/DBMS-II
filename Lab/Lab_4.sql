--Part – A
--1. Write a function to print "hello world".
CREATE FUNCTION FN_HELLO_WORLD()
RETURNS VARCHAR(100)
AS
BEGIN
	RETURN 'HELLO WORLD'
END

SELECT DBO.FN_HELLO_WORLD()

--2. Write a function which returns addition of two numbers.
CREATE FUNCTION FN_ADDITION_TWO_NUMBER
(
	@NUM1 INT,
	@NUM2 INT
)
RETURNS INT
AS
BEGIN
	RETURN @NUM1+@NUM2
END

SELECT DBO.FN_ADDITION_TWO_NUMBER (10,5)
--3. Write a function to check whether the given number is ODD or EVEN.
CREATE OR ALTER FUNCTION FN_ODD_OR_EVEN
(
	@N1 VARCHAR(200)
)
RETURNS VARCHAR(200)
AS
BEGIN
	
	IF (@N1%2=0)
	
		RETURN 'EVEN'
	
	ELSE
	
		RETURN 'ODD'
	
	RETURN 'INVALID'
END

SELECT DBO.FN_ODD_OR_EVEN (12)

select * from Person
--4. Write a function which returns a table with details of a person whose first name starts with B.

CREATE OR ALTER FUNCTION FN_PERSON_STARTNAME_B()
RETURNS TABLE
AS
	RETURN (SELECT * FROM PERSON
			WHERE FIRSTNAME LIKE 'B%')

SELECT * FROM FN_PERSON_STARTNAME_B()

--5. Write a function which returns a table with unique first names from the person table.
CREATE OR ALTER FUNCTION FN_UNIQUE_FIRSTNAME_B()
RETURNS TABLE
AS
	RETURN (SELECT DISTINCT FIRSTNAME FROM PERSON)
			
SELECT * FROM FN_UNIQUE_FIRSTNAME_B()

--6. Write a function to print number from 1 to N. (Using while loop)
CREATE OR ALTER FUNCTION FN_1_TO_N_PRIME_NUMBER
(
	@N INT
)
RETURNS VARCHAR(MAX)
AS
BEGIN
	DECLARE @I INT = 1
	DECLARE	@RESULT VARCHAR(MAX)=' '
	WHILE (@I<=@N)
	BEGIN
		SET @RESULT= @RESULT+CAST(@I AS VARCHAR)+' '
		SET @I=@I+1
	END
	RETURN @RESULT
END

SELECT DBO.FN_1_TO_N_PRIME_NUMBER(12)

--7. Write a function to find the factorial of a given integer.
CREATE OR ALTER FUNCTION FN_FACTORIAL
(
	@N INT
)
RETURNS INT
AS
BEGIN
	DECLARE @I INT = 1
	DECLARE @FAC INT=1
	WHILE @I<=@N
	BEGIN
		SET @FAC=@FAC*@I
		SET @I=@I+1
	END
	RETURN @FAC
END

SELECT DBO.FN_FACTORIAL(5)

--8. Write a function to compare two integers and return the comparison result. (Using Case statement)
CREATE OR ALTER FUNCTION FN_COMPARISON
(
	@N1 INT,
	@N2 INT
)
RETURNS VARCHAR(100)
AS
BEGIN
	DECLARE @ANS VARCHAR(100)=' '
	SET @ANS=CASE
		WHEN @N1 > @N2 THEN CAST(@N1 AS VARCHAR) + ' IS GREATER THAN ' + CAST(@N2 AS VARCHAR)
        WHEN @N1 < @N2 THEN CAST(@N1 AS VARCHAR) + ' IS LESS THAN ' + CAST(@N2 AS VARCHAR)
	END;
	RETURN @ANS
END

SELECT DBO.FN_COMPARISON(15,13)

