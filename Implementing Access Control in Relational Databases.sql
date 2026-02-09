// STEP 1: Create the Main Database Table :
CREATE TABLE employees (
    emp_id NUMBER PRIMARY KEY,
    emp_name VARCHAR2(100),
    department VARCHAR2(50),
    salary NUMBER,
    role VARCHAR2(50)
);

// STEP 2: Insert Sample Data:
INSERT INTO employees VALUES (1, 'Raja', 'IT', 60000, 'Developer');
INSERT INTO employees VALUES (2, 'Sathish', 'HR', 45000, 'HR-Analyst');
INSERT INTO employees VALUES (3, 'Narmadha', 'Finance', 70000, 'Accountant');
INSERT INTO employees VALUES (4, 'Shama', 'IT', 75000, 'Manager');
COMMIT;


// STEP 3: Create Users :
CREATE USER manager IDENTIFIED BY manager123;
CREATE USER employee IDENTIFIED BY emp123;

// STEP 4: Grant Basic Permissions :
GRANT CREATE SESSION TO manager;
GRANT CREATE SESSION TO employee;

// STEP 5: Create Roles :
CREATE ROLE manager_role;
CREATE ROLE employee_role;

//STEP 6: Grant Table Privileges to Roles :
// Manager gets full access :
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;

// GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON employees TO employee_role;


// STEP 7: Assign Roles to Users :
GRANT manager_role TO manager;
GRANT employee_role TO employee;

// STEP 8: Create a Restricted View for Employees :
// Employees should only see their own record—not all data.
CREATE OR REPLACE VIEW employee_view AS
SELECT emp_id, emp_name, department, role
FROM employees;

// Grant the employee user access to the restricted view:
GRANT SELECT ON employee_view TO employee;


// STEP 9: Test as Manager User :
-- Login as manager
SELECT * FROM employees;   -- FULL access

UPDATE employees SET salary = 80000 WHERE emp_id = 1;


// STEP 10: Test as Employee User:
-- Login as employee
SELECT * FROM employee_view;   -- LIMITED access
SELECT * FROM employees;       -- ERROR (no privilege)


// Drop :
DROP VIEW employee_view;
DROP ROLE manager_role;
DROP ROLE employee_role;
DROP USER manager CASCADE;
DROP USER employee CASCADE;
DROP TABLE employees;
