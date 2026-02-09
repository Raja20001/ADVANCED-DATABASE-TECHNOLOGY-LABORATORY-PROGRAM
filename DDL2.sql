// Create DEPARTMENT
CREATE TABLE department (
    dept_id      NUMBER       CONSTRAINT dept_pk PRIMARY KEY,
    dept_name    VARCHAR2(50) CONSTRAINT dept_name_uk UNIQUE,
    location     VARCHAR2(50) NOT NULL
);


// Create EMPLOYEE Table
CREATE TABLE employee (
    emp_id      NUMBER       CONSTRAINT emp_pk PRIMARY KEY,
    emp_name    VARCHAR2(50) NOT NULL,
    salary      NUMBER       CONSTRAINT sal_check CHECK (salary > 0),
    dept_id     NUMBER,
    CONSTRAINT emp_fk_dept FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

// Insert
INSERT INTO department VALUES (10, 'HR', 'Chennai');
INSERT INTO department VALUES (20, 'IT', 'Bangalore');
INSERT INTO department VALUES (30, 'Finance', 'Chennai');

// Insert Records to Employee
INSERT INTO employee VALUES (101, 'Raja', 50000, 10);
INSERT INTO employee VALUES (102, 'Dhivakar', 45000, 20);
INSERT INTO employee VALUES (103, 'Shama', 55000, 30);

//Create a Simple View:
CREATE VIEW emp_view AS
SELECT emp_id, emp_name, salary
FROM employee;

// Query the View
SELECT * FROM emp_view;

// Create a Join View
CREATE VIEW emp_dept_view AS
SELECT e.emp_id, e.emp_name, e.salary, d.dept_name, d.location
FROM employee e
JOIN department d ON e.dept_id = d.dept_id;

SELECT * FROM emp_dept_view;


// Dropping Views and Tables
DROP VIEW emp_view;
DROP VIEW emp_dept_view;

DROP TABLE employee;
DROP TABLE department;


--SELECT table_name FROM user_tables WHERE table_name = 'DEPARTMENT';
--DROP TABLE department CASCADE CONSTRAINTS;
--SELECT view_name FROM user_views WHERE view_name = 'DEPARTMENT';

--DROP VIEW department;
--SELECT constraint_name 
--FROM user_constraints 
--WHERE constraint_name IN ('DEPT_PK', 'DEPT_NAME_UK');



