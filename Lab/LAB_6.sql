
-- Create the Products table
CREATE TABLE Products (
 Product_id INT PRIMARY KEY,
 Product_Name VARCHAR(250) NOT NULL,
 Price DECIMAL(10, 2) NOT NULL
);

-- Insert data into the Products table
INSERT INTO Products (Product_id, Product_Name, Price) VALUES
(1, 'Smartphone', 35000),
(2, 'Laptop', 65000),
(3, 'Headphones', 5500),
(4, 'Television', 85000),
(5, 'Gaming Console', 32000);

DROP TABLE Products
--Part - A

--1. Create a cursor Product_Cursor to fetch all the rows from a products table.

DECLARE 
	@Product_id int,
	@Product_Name VARCHAR(250),
	@Price DECIMAL(10, 2)

DECLARE Product_Cursor CURSOR
FOR SELECT 
		Product_id,
		Product_Name,
		Price
	FROM Products

OPEN Product_Cursor;
FETCH NEXT FROM Product_Cursor INTO
	@Product_id,
	@Product_Name,
	@Price;
WHILE @@FETCH_STATUS = 0
	BEGIN
		PRINT CAST(@Product_id AS VARCHAR) + '-' + @Product_Name + '-' + CAST(@Price AS VARCHAR)
		FETCH NEXT FROM Product_Cursor INTO
			@Product_id,
			@Product_Name,
			@Price;
	END;
CLOSE Product_Cursor;
DEALLOCATE Product_Cursor;

--2. Create a cursor Product_Cursor_Fetch to fetch the records in form of ProductID_ProductName.
--(Example: 1_Smartphone)

DECLARE 
	@id int,
	@Name VARCHAR(250)
	
DECLARE Product_Cursor_Fetch CURSOR
FOR SELECT 
		Product_id,
		Product_Name
	FROM Products

OPEN Product_Cursor_Fetch;
FETCH NEXT FROM Product_Cursor_Fetch INTO
	@id,
	@Name;
WHILE @@FETCH_STATUS = 0
	BEGIN
		PRINT CAST(@id AS VARCHAR) + '_' + @Name
		FETCH NEXT FROM Product_Cursor_Fetch INTO
			@id,
			@Name;
	END;
CLOSE Product_Cursor_Fetch;
DEALLOCATE Product_Cursor_Fetch;

--3. Create a Cursor to Find and Display Products Above Price 30,000.

DECLARE 
	@id1 int,
	@Name1 VARCHAR(250),
	@Price1 DECIMAL(10, 2)
	
DECLARE Product_Cursor_FindDisplay CURSOR
FOR SELECT 
		Product_id,
		Product_Name,
		Price
	FROM Products

OPEN Product_Cursor_FindDisplay;
FETCH NEXT FROM Product_Cursor_FindDisplay INTO
	@id1,
	@Name1,
	@Price1;
WHILE @@FETCH_STATUS = 0
	BEGIN
		if @Price1>30000
		PRINT CAST(@id1 AS VARCHAR) + '-' + @Name1 + '-' + CAST(@Price1 AS VARCHAR)
		FETCH NEXT FROM Product_Cursor_FindDisplay INTO
			@id1,
			@Name1,
			@Price1;
	END;
CLOSE Product_Cursor_FindDisplay;
DEALLOCATE Product_Cursor_FindDisplay;

--4. Create a cursor Product_CursorDelete that deletes all the data from the Products table.
DECLARE 
	@PRODUCET_ID INT
DECLARE Product_CursorDelete CURSOR
FOR SELECT 
		Product_id
	FROM Products

OPEN Product_CursorDelete;
FETCH NEXT FROM Product_CursorDelete INTO
	@PRODUCET_ID
WHILE @@FETCH_STATUS = 0
	BEGIN
		DELETE FROM Products
		FETCH NEXT FROM Product_CursorDelete INTO
		@PRODUCT_ID
	END;
CLOSE Product_CursorDelete;
DEALLOCATE Product_CursorDelete;




--Part – B
--5. Create a cursor Product_CursorUpdate that retrieves all the data from the products table and increases
--the price by 10%.

DECLARE 
	@Productid int,
	@ProductName VARCHAR(250),
	@ProductPrice DECIMAL(10, 2)

DECLARE Product_CursorUpdate CURSOR
FOR SELECT 
		Product_id,
		Product_Name,
		Price
	FROM Products

OPEN Product_CursorUpdate;
FETCH NEXT FROM Product_CursorUpdate INTO
	@Productid,
	@ProductName,
	@ProductPrice;
WHILE @@FETCH_STATUS = 0
	BEGIN

	UPDATE Products
	SET Price=Price+Price*0.1
	WHERE Product_id=@Productid
		PRINT CAST(@Productid AS VARCHAR) + '-' + @ProductName + '-' + CAST(@ProductPrice AS VARCHAR)
		FETCH NEXT FROM Product_CursorUpdate INTO
			@Productid,
		@ProductName,
		@ProductPrice;
	END;
CLOSE Product_CursorUpdate;
DEALLOCATE Product_CursorUpdate;

SELECT * FROM Products

--6. Create a Cursor to Rounds the price of each product to the nearest whole number.

DECLARE 
	@Productid int,
	@ProductName VARCHAR(250),
	@ProductPrice DECIMAL(10, 2)

DECLARE Product_Cursor_ROUNDOF CURSOR
FOR SELECT 
		Product_id,
		Product_Name,
		Price
	FROM Products

OPEN Product_Cursor_ROUNDOF;
FETCH NEXT FROM Product_Cursor_ROUNDOF INTO
	@Productid,
	@ProductName,
	@ProductPrice;
WHILE @@FETCH_STATUS = 0
	BEGIN

	UPDATE Products
	SET Price=ROUND(PRICE,0)
		PRINT CAST(@Productid AS VARCHAR) + '-' + @ProductName + '-' + CAST(@ProductPrice AS VARCHAR)
		FETCH NEXT FROM Product_Cursor_ROUNDOF INTO
			@Productid,
		@ProductName,
		@ProductPrice;
	END;
CLOSE Product_Cursor_ROUNDOF;
DEALLOCATE Product_Cursor_ROUNDOF;
	
--Part – C

-- Create the NEWProducts table
CREATE TABLE NEWProducts (
 Product_id INT PRIMARY KEY,
 Product_Name VARCHAR(250) NOT NULL,
 Price DECIMAL(10, 2) NOT NULL
);

--7. Create a cursor to insert details of Products into the NewProducts table if the product is “Laptop”
--(Note: Create NewProducts table first with same fields as Products table).

DECLARE 
	@Product_id int,
	@Product_Name VARCHAR(250),
	@Price DECIMAL(10, 2)

DECLARE Product_Cursor_NewProducts CURSOR
FOR SELECT 
		Product_id,
		Product_Name,
		Price
	FROM Products

OPEN Product_Cursor_NewProducts;
FETCH NEXT FROM Product_Cursor_NewProducts INTO
	@Product_id,
	@Product_Name,
	@Price;
WHILE @@FETCH_STATUS = 0
	BEGIN
		IF @Product_Name = 'Laptop'
		BEGIN
			INSERT INTO NEWProducts VALUES (@Product_id,@Product_Name,@Price)
			PRINT CAST(@Product_id AS VARCHAR) + '-' + @Product_Name + '-' + CAST(@Price AS VARCHAR)
		END
			FETCH NEXT FROM Product_Cursor_NewProducts INTO
				@Product_id,
				@Product_Name,
				@Price;
	END;
CLOSE Product_Cursor_NewProducts;
DEALLOCATE Product_Cursor_NewProducts;


--8. Create a Cursor to Archive High-Price Products in a New Table (ArchivedProducts), Moves products
--with a price above 50000 to an archive table, removing them from the original Products table.

DECLARE 
	@Product_id int,
	@Product_Name VARCHAR(250),
	@Price DECIMAL(10, 2)

DECLARE Product_CursorArchive CURSOR FOR
SELECT Product_id, Product_Name, Price
FROM Products
WHERE Price > 50000;

OPEN Product_CursorArchive;
FETCH NEXT FROM Product_CursorArchive INTO @Product_id, @Product_Name, @Price;

WHILE @@FETCH_STATUS = 0
BEGIN
    -- Insert into ArchivedProducts and remove from Products
    INSERT INTO ArchivedProducts (Product_id, Product_Name, Price)
    VALUES (@Product_id, @Product_Name, @Price);
    
    DELETE FROM Products WHERE Product_id = @Product_id;

    FETCH NEXT FROM Product_CursorArchive INTO @Product_id, @Product_Name, @Price;
END

CLOSE Product_CursorArchive;
DEALLOCATE Product_CursorArchive;