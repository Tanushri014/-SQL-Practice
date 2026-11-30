-- getting started 
-- Level 1: Database & Table Creation (DDL)
-- Concepts: CREATE, ALTER, DROP
-- 1. Create a database named CompanyDB.
create database companyDB;
-- 2. Create a table named Departments with:
--    - DepartmentID
--    - DepartmentName
--    - Location

CREATE TABLE DEPARTMENTS( DepartmentID INT ,DepartmentName VARCHAR(20),Location VARCHAR(10));
-- 3. Create an Employees table with:
--    - EmployeeID
--    - Name
--    - Age
--    - DepartmentID
--    - Salary
--    - City
CREATE TABLE EMPLOYEES(EmployeeID INT ,Name VARCHAR(20), Age INT , DepartmentID INT , Salary DOUBLE (10,2), City VARCHAR(10));
-- 4. Add a new column Email to the Employees table.

ALTER TABLE EMPLOYEES 
ADD column EMAIL VARCHAR(30);
-- 5. Modify the datatype of Name to VARCHAR(100).

ALTER TABLE EMPLOYEES 
MODIFY COLUMN NAME VARCHAR(100);
-- 6. Rename the column City to EmployeeCity.

ALTER TABLE EMPLOYEES 
RENAME COLUMN  CITY TO EMPLOYEECITY;
-- 7. Delete the Email column.
ALTER TABLE Employees
DROP COLUMN Email;

-- 8. Create a temporary practice table named EmployeeBackup and then drop it.
CREATE TABLE EmployeeBackup (
    ID INT
);

DROP TABLE EmployeeBackup;



-- Level 2: Constraints
-- Concepts: PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, AUTO_INCREMENT
-- 9. Create a table Students with:
--    - StudentID (Primary Key, Auto Increment)
--    - Name (NOT NULL)
--    - Email (UNIQUE)
--    - Age

create table students(StudentID int Primary Key auto_increment, Name varchar (20) NOT NULL,
Email varchar(10) UNIQUE,
 Age int );
-- 10. Create a foreign key relationship between Employees and Departments.

-- we are going to create a foreign key relation on department id 
ALTER TABLE Employees
ADD CONSTRAINT fk_department
FOREIGN KEY (DepartmentID)
REFERENCES Departments(DepartmentID);
-- 11. Can a table have multiple UNIQUE constraints?
-- yes a table can have multiple unique constraints.
-- 12. What is the difference between PRIMARY KEY and UNIQUE?
-- | PRIMARY KEY | UNIQUE |
-- |---|---|
-- | Uniquely identifies each record. | Ensures values are unique. |
-- | Cannot contain NULL. | Can contain NULL (MySQL permits multiple NULL values). |
-- | Only one PRIMARY KEY constraint per table. | Multiple UNIQUE constraints are allowed. |
-- | Can consist of multiple columns. | Can also consist of multiple columns. |
-- 13. Can a FOREIGN KEY contain NULL values?
-- yes it can be null 


-- Level 3: Data Manipulation (DML)
-- Concepts: INSERT, UPDATE, DELETE
-- 14. Insert all five department records into Departments.
INSERT INTO departments(DepartmentID, DepartmentName, Location)
VALUES
((1,'MANAGER','pune'),
(2,'MARKETING','mumbai'),
(3,'HR','pune'),
(4,'DEVELOPER','DELHI'),
(5,'IT','WARAD'));
-- 15. Insert all eight employee records into Employees.
--    - EmployeeID
--    - Name
--    - Age
--    - DepartmentID
--    - Salary
--    - City

INSERT INTO EMPLOYEES(EmployeeID,Name,Age,DepartmentID,Salary,City)
VALUES
(108,'MANISHA',20,1,98000,'pune'),
(2,'RAHUL',23,1,98000,'mumbai'),
(3,'MUGDHA',24,4,58000,'pune'),
(4,'NEHA',22,2,38000,'DELHI'),
(5,'SHANI',29,3,45000,'WARAD');
-- 16. Insert a new employee named Anjali, aged 24, earning 50000 in the IT department.
INSERT INTO employees VALUE(6,'ANJALI',24,5,50000,'RAUR');

-- 17. Update Rahul's salary to 50000.
UPDATE EMPLOYEES 
SET SALARY =50000
WHERE NAME='RAHUL';

-- 18. Increase the salary of all employees by 10%.
UPDATE Employees
SET Salary = Salary + (Salary * 10) / 100;
-- 19. Delete the employee whose EmployeeID is 108.
DELETE FROM employees WHERE EMPLOYEEID=108;
-- 20. Delete all employees belonging to the Marketing department.
DELETE e
FROM Employees e
JOIN Departments d
ON e.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'MARKETING';