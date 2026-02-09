CREATE TABLE students(
    id NUMBER,
    name VARCHAR2(50),
    dept VARCHAR2(10),
    marks NUMBER
);

INSERT INTO students VALUES (101, 'Raja', 'CSE', 89);
INSERT INTO students VALUES (102, 'Priya', 'IT', 92);

SELECT XMLELEMENT("students",
         XMLAGG(
             XMLELEMENT("student",
                 XMLFOREST(
                     id AS "id",
                     name AS "name",
                     dept AS "department",
                     marks AS "marks"
                 )
             )
         )
       ).getClobVal() AS xml_output
FROM students;



