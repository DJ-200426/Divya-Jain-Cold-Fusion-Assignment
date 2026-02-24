create database CompanyITT
GO

use companyITT
GO


CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY IDENTITY(1,1),
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(100) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    DepartmentID INT,
    HireDate DATE DEFAULT GETDATE(),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY IDENTITY(1,1),
    ProjectName VARCHAR(100) NOT NULL,
    Budget DECIMAL(12,2),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


CREATE TABLE AuditLog (
    LogID INT PRIMARY KEY IDENTITY(1,1),
    AuditMessage varchar(999),
    ActionDate DATETIME DEFAULT GETDATE()
);


INSERT INTO Departments (DepartmentName)
VALUES 
('IT'),
('HR'),
('Finance'),
('Marketing'),
('Sales'),
('Operations'),
('Admin'),
('R&D');


INSERT INTO Employees (Name, Salary, DepartmentID)
VALUES 
('Srishti', 50000, 2),
('Riya', 60000, 1),
('Divy', 70000, 1),
('Mayank', 55000, 3),
('Siddarth', 65000, 4),
('Kalpak', 48000, 5),
('Shreya', 72000, 6),
('Keyur', 153000, 7);

INSERT INTO Projects (ProjectName, Budget, DepartmentID)
VALUES
('ERP System', 200000, 1),
('Recruitment Portal', 50000, 2),
('Tax Automation', 120000, 3),
('Ad Campaign 2026', 80000, 4),
('CRM Upgrade', 150000, 5),
('Logistics System', 90000, 6),
('Office Renovation', 40000, 7),
('AI Research', 300000, 8);

SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM Projects;

select * from Departments 
order by DepartmentID asc

Update Departments 
set DepartmentName = 'HUMAN RESOURCES'
where DepartmentID = 1

Update Employees  
set DepartmentID = 9
where EmployeeID = 3


DELETE FROM Projects
WHERE ProjectName = 'Recruitment Portal';

BEGIN TRANSACTION 

BEGIN TRY 
    UPDATE Employees 
    SET Salary = Salary * 0.10
    where DepartmentID = 1;


    DELETE FROM Employees
    WHERE Name = 'Srishti';

commit ;
End try
begin catch 
   ROLLBACK ;
END CATCH;


----store procedure----

Create or Alter PROCEDURE GetEmployeesByDepartment
    @DepartmentID INT
AS
BEGIN
   SET NOCOUNT ON;
    SELECT e.EmployeeID, e.Name, e.Salary,d.DepartmentName ,p.ProjectID ,p.ProjectName 
    FROM Employees e
    JOIN Departments d ON e.DepartmentID = d.DepartmentID
    JOIN Projects p ON d.DepartmentID  = p.DepartmentID 
    WHERE d.DepartmentID    =  @DepartmentID  ;
END;


execute GetEmployeesByDepartment @DepartmentID = 6;

 CREATE or ALTER VIEW EmployeeDetailsView
AS
SELECT 
    e.EmployeeID,
    e.Name,
    d.DepartmentName,
    e.HireDate
FROM Employees e
JOIN Departments d 
ON e.DepartmentID = d.DepartmentID
join Projects p
on d.DepartmentID = p.ProjectID ;

select * from  EmployeeDetailsView




----Trigger------

Create or Alter TRIGGER trAfterInsertEmployee
ON Employees
AFTER INSERT
AS
BEGIN
    INSERT INTO AuditLog (AuditMessage)
    SELECT 'new record inserted in employees tabel , EmpID: '+ cast(EmployeeID as varchar(4)) + ' Name: ' + name +
    ' Salary: ' + cast(Salary as varchar(10)) + ' HireDate: ' + cast(GETDATE() as varchar(20))
    FROM inserted;
END;

select * from AuditLog ;

CREATE TRIGGER trg_PreventEmployeeDelete
ON Employees
INSTEAD OF DELETE
AS
BEGIN
    INSERT INTO AuditLog (AuditMessage)
    SELECT 'new record inserted in employees tabel , EmpID: '+ cast(EmployeeID as varchar(4)) + ' Name: ' + name +
    ' Salary: ' + cast(Salary as varchar(10)) + ' HireDate: ' + cast(GETDATE() as varchar(20))
    FROM deleted;

    RAISERROR ('Deletion blocked and logged.', 16, 1);
END;

delete from Employees  where EmployeeID = 3

select * from Employees



-----cursor-------

DECLARE @EmpID INT;
DECLARE @Salary DECIMAL(10,2);

DECLARE emp_cursor CURSOR FOR
SELECT EmployeeID, Salary FROM Employees;

OPEN emp_cursor;

FETCH NEXT FROM emp_cursor INTO @EmpID, @Salary;

WHILE @@FETCH_STATUS = 0

BEGIN
    IF @Salary < 55000
    BEGIN
        UPDATE Employees
        SET Salary = Salary * 1.05
        WHERE EmployeeID = @EmpID;
    END

    FETCH NEXT FROM emp_cursor INTO @EmpID, @Salary;
END

CLOSE emp_cursor;
DEALLOCATE emp_cursor;

----Set based query -----

UPDATE E
SET E.Salary = E.Salary + 1000
FROM Employees E
JOIN Departments D ON E.DepartmentID = D.DepartmentID;







