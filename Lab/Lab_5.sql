-- Creating PersonInfo Table 

CREATE TABLE PersonInfo ( 
PersonID INT PRIMARY KEY, 
PersonName VARCHAR(100) NOT NULL, 
Salary DECIMAL(8,2) NOT NULL, 
JoiningDate DATETIME NULL, 
City VARCHAR(100) NOT NULL, 
Age INT NULL, 
BirthDate DATETIME NOT NULL 

); -- Creating PersonLog Table 

CREATE TABLE PersonLog ( 
PLogID INT PRIMARY KEY IDENTITY(1,1), 
PersonID INT NOT NULL, 
PersonName VARCHAR(250) NOT NULL, 
Operation VARCHAR(50) NOT NULL, 
UpdateDate DATETIME NOT NULL, 
FOREIGN KEY (PersonID) REFERENCES PersonInfo(PersonID) ON DELETE CASCADE 
);
-- 1..Create a trigger that fires on INSERT, UPDATE and DELETE operation on the PersonInfo table to display 
-- a message “Record is Affected.” 
CREATE TRIGGER trg_RecordAffected
ON PersonInfo
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    PRINT 'Record is Affected.'
END;

-- 2..Create a trigger that fires on INSERT, UPDATE and DELETE operation on the PersonInfo table. For that, 
-- log all operations performed on the person table into PersonLog.
CREATE TRIGGER trg_LogOperations
ON PersonInfo
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    -- Insert logs for INSERT operations
    IF EXISTS (SELECT * FROM inserted)
    BEGIN
        INSERT INTO PersonLog (PersonID, PersonName, Operation, UpdateDate)
        SELECT PersonID, PersonName, 'INSERT', GETDATE()
        FROM inserted;
    END;

    -- Insert logs for DELETE operations
    IF EXISTS (SELECT * FROM deleted)
    BEGIN
        INSERT INTO PersonLog (PersonID, PersonName, Operation, UpdateDate)
        SELECT PersonID, PersonName, 'DELETE', GETDATE()
        FROM deleted;
    END;

    -- Insert logs for UPDATE operations
    IF EXISTS (SELECT * FROM inserted) AND EXISTS (SELECT * FROM deleted)
    BEGIN
        INSERT INTO PersonLog (PersonID, PersonName, Operation, UpdateDate)
        SELECT PersonID, PersonName, 'UPDATE', GETDATE()
        FROM inserted;
    END;
END;

-- 3..Create an INSTEAD OF trigger that fires on INSERT, UPDATE and DELETE operation on the PersonInfo 
-- table. For that, log all operations performed on the person table into PersonLog. 
CREATE TRIGGER trg_InsteadOfLogOperations
ON PersonInfo
INSTEAD OF INSERT, UPDATE, DELETE
AS
BEGIN
    -- Log insert operation and insert into PersonInfo
    IF EXISTS (SELECT * FROM inserted)
    BEGIN
        INSERT INTO PersonLog (PersonID, PersonName, Operation, UpdateDate)
        SELECT PersonID, PersonName, 'INSERT', GETDATE()
        FROM inserted;

        INSERT INTO PersonInfo (PersonID, PersonName, Salary, JoiningDate, City, Age, BirthDate)
        SELECT PersonID, PersonName, Salary, JoiningDate, City, Age, BirthDate
        FROM inserted;
    END;

    -- Log delete operation and delete from PersonInfo
    IF EXISTS (SELECT * FROM deleted)
    BEGIN
        INSERT INTO PersonLog (PersonID, PersonName, Operation, UpdateDate)
        SELECT PersonID, PersonName, 'DELETE', GETDATE()
        FROM deleted;

        DELETE FROM PersonInfo
        WHERE PersonID IN (SELECT PersonID FROM deleted);
    END;

    -- Log update operation and update PersonInfo
    IF EXISTS (SELECT * FROM inserted) AND EXISTS (SELECT * FROM deleted)
    BEGIN
        INSERT INTO PersonLog (PersonID, PersonName, Operation, UpdateDate)
        SELECT PersonID, PersonName, 'UPDATE', GETDATE()
        FROM inserted;

        UPDATE PersonInfo
        SET PersonName = i.PersonName,
            Salary = i.Salary,
            JoiningDate = i.JoiningDate,
            City = i.City,
            Age = i.Age,
            BirthDate = i.BirthDate
        FROM PersonInfo p
        JOIN inserted i ON p.PersonID = i.PersonID;
    END;
END;

-- 4..Create a trigger that fires on INSERT operation on the PersonInfo table to convert person name into 
-- uppercase whenever the record is inserted. 
CREATE TRIGGER trg_UpperCasePersonName
ON PersonInfo
AFTER INSERT
AS
BEGIN
    UPDATE PersonInfo
    SET PersonName = UPPER(PersonName)
    WHERE PersonID IN (SELECT PersonID FROM inserted);
END;

-- 5..Create trigger that prevent duplicate entries of person name on PersonInfo table. 
CREATE TRIGGER trg_PreventDuplicatePersonName
ON PersonInfo
INSTEAD OF INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM PersonInfo p
        JOIN inserted i ON p.PersonName = i.PersonName
    )
    BEGIN
        RAISERROR('Duplicate PersonName is not allowed.', 16, 1);
        ROLLBACK TRANSACTION;
    END
    ELSE
    BEGIN
        INSERT INTO PersonInfo (PersonID, PersonName, Salary, JoiningDate, City, Age, BirthDate)
        SELECT PersonID, PersonName, Salary, JoiningDate, City, Age, BirthDate
        FROM inserted;
    END;
END;

-- 6..Create trigger that prevent Age below 18 years. 
CREATE TRIGGER trg_PreventUnderage
ON PersonInfo
INSTEAD OF INSERT
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE Age < 18)
    BEGIN
        RAISERROR('Age below 18 is not allowed.', 16, 1);
        ROLLBACK TRANSACTION;
    END
    ELSE
    BEGIN
        INSERT INTO PersonInfo (PersonID, PersonName, Salary, JoiningDate, City, Age, BirthDate)
        SELECT PersonID, PersonName, Salary, JoiningDate, City, Age, BirthDate
        FROM inserted;
    END;
END;


