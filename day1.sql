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


