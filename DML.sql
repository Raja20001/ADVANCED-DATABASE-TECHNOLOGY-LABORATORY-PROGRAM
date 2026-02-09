// CREATE TABLES
CREATE TABLE student (
    stud_id     NUMBER PRIMARY KEY,
    stud_name   VARCHAR2(50) NOT NULL,
    department  VARCHAR2(30),
    marks       NUMBER
);

CREATE TABLE staff (
    staff_id    NUMBER PRIMARY KEY,
    staff_name  VARCHAR2(50),
    department  VARCHAR2(30)
);

// Insert into STUDENT
INSERT INTO student VALUES (1, 'Raja', 'CSE', 85);
INSERT INTO student VALUES (2, 'Dhiva', 'ECE', 78);
INSERT INTO student VALUES (3, 'Arun', 'CSE', 92);
INSERT INTO student VALUES (4, 'Kishore', 'IT', 88);
// Insert into STAFF
INSERT INTO staff VALUES (101, 'Dr. Kumar', 'CSE');
INSERT INTO staff VALUES (102, 'Dr. Meena', 'ECE');
INSERT INTO staff VALUES (103, 'Dr. John', 'MECH');
COMMIT;

// UPDATE STATEMENT
UPDATE student
SET marks = marks + 5
WHERE department = 'CSE';
------------------------------------------------------------------------------
// CARTESIAN PRODUCT (all combinations of STUDENT × STAFF)
SELECT stud_name, staff_name
FROM student, staff;

// EQUI JOIN(Match students & staff with same department)
SELECT s.stud_name, st.staff_name, s.department
FROM student s
JOIN staff st
ON s.department = st.department;

// LEFT OUTER JOIN (Shows all students even if no staff in same department.)
SELECT s.stud_name, s.department, st.staff_name
FROM student s
LEFT OUTER JOIN staff st
ON s.department = st.department;

// RIGHT OUTER JOIN (Shows all staff even if no student in department.)
SELECT s.stud_name, st.staff_name, st.department
FROM student s
RIGHT OUTER JOIN staff st
ON s.department = st.department;

// FULL OUTER JOIN (Shows all students + all staff (even unmatched))
SELECT s.stud_name, st.staff_name, s.department, st.department
FROM student s
FULL OUTER JOIN staff st
ON s.department = st.department;
-------------------------------------------------------------------
//AGGREGATE FUNCTIONS:
-- Total Students
SELECT COUNT(*) AS total_students
FROM student;

-- Maximum Marks
SELECT MAX(marks) AS highest_marks
FROM student;

-- Average Marks
SELECT AVG(marks) AS average_marks
FROM student;
--------------------------------------------------------------------
// SET OPERATIONS:
-- List of departments in STUDENT
SELECT department FROM student
UNION
SELECT department FROM staff;

-- Common departments
SELECT department FROM student
INTERSECT
SELECT department FROM staff;

-- Departments present in STUDENT but not in STAFF
SELECT department FROM student
MINUS
SELECT department FROM staff;
---------------------------------------------------------------------
// NESTED QUERIES:
-- Students with marks greater than average marks
SELECT stud_name, marks
FROM student
WHERE marks > (SELECT AVG(marks) FROM student);

-- List staff working in departments where students scored above 90
SELECT staff_name 
FROM staff
WHERE department IN (
    SELECT department 
    FROM student 
    WHERE marks > 90
);

-----------------------------------------------------------------------
DROP TABLE student;
DROP TABLE staff;