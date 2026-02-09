// STEP 1 — Create Main Student Table 


CREATE TABLE student (
    stud_id     NUMBER PRIMARY KEY,
    stud_name   VARCHAR2(50),
    dept        VARCHAR2(30),
    marks       NUMBER
);


// STEP 2 — Create Audit Table

CREATE TABLE student_audit (
    action_time     DATE,
    action_type     VARCHAR2(30),
    trigger_type    VARCHAR2(25),
    stud_id         NUMBER,
    old_marks       NUMBER,
    new_marks       NUMBER
);
/
DROP TABLE student_audit PURGE;
DROP TABLE student PURGE;

// STEP 3 — Create Statement-Level Trigger
CREATE OR REPLACE TRIGGER stmt_student_update
AFTER UPDATE ON student
BEGIN
    INSERT INTO student_audit(action_time, action_type, trigger_type)
    VALUES (SYSDATE, 'STUDENT TABLE UPDATED', 'STATEMENT LEVEL');
END;
/

// STEP 4 — Insert Students
INSERT INTO student VALUES (1, 'RAJU', 'CSE', 85);
INSERT INTO student VALUES (2, 'KUMAR', 'ECE', 90);
INSERT INTO student VALUES (3, 'PRIYA', 'IT', 78);
COMMIT;


// STEP 5 — Update Students (Trigger Fires Once)
UPDATE student
SET marks = marks + 5
WHERE dept = 'CSE';


SELECT * FROM student_audit;

// PART B — ROW LEVEL TRIGGER:
CREATE OR REPLACE TRIGGER row_student_marks
AFTER UPDATE OF marks ON student
FOR EACH ROW
BEGIN
    INSERT INTO student_audit(
        action_time, action_type, trigger_type,
        stud_id, old_marks, new_marks
    ) VALUES (
        SYSDATE,
        'MARKS CHANGED',
        'ROW LEVEL',
        :NEW.stud_id,
        :OLD.marks,
        :NEW.marks
    );
END;
/

// STEP 7 — Update
UPDATE student
SET marks = marks + 10
WHERE dept = 'ECE';


SELECT * FROM student_audit ORDER BY action_time;







