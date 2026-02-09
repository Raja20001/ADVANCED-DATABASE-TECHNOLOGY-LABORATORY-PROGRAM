// STEP 1 — CREATE NEW TABLE + INSERT XML (INPUT DATA)
-- DROP old table if needed
DROP TABLE xml_employees PURGE;

-- Create table to store employee XML
CREATE TABLE xml_employees (
    emp_id NUMBER PRIMARY KEY,
    emp_xml XMLTYPE
);

-- Insert XML RECORD 1
INSERT INTO xml_employees VALUES (
  1,
  XMLTYPE('
    <employee>
        <id>201</id>
        <name>Arun</name>
        <role>Developer</role>
        <salary>45000</salary>
        <department>IT</department>
    </employee>')
);

-- Insert XML RECORD 2
INSERT INTO xml_employees VALUES (
  2,
  XMLTYPE('
    <employee>
        <id>202</id>
        <name>Meena</name>
        <role>Tester</role>
        <salary>52000</salary>
        <department>QA</department>
    </employee>')
);

-- Insert XML RECORD 3
INSERT INTO xml_employees VALUES (
  3,
  XMLTYPE('
    <employee>
        <id>203</id>
        <name>Ravi</name>
        <role>Manager</role>
        <salary>80000</salary>
        <department>HR</department>
    </employee>')
);

COMMIT;

// STEP 2 — DISPLAY RAW XML
SELECT emp_id, emp_xml.getClobVal() AS xml_output
FROM xml_employees
ORDER BY emp_id;
---------------------------------------------------------------------------
// STEP 3 — EXTRACT SINGLE ELEMENT (EXTRACTVALUE)
SELECT emp_id,
       EXTRACTVALUE(emp_xml, '/employee/name') AS emp_name
FROM xml_employees;
------------------------------------------------------------------------------
// STEP 4 — EXTRACT MULTIPLE ELEMENTS
SELECT emp_id,
       EXTRACTVALUE(emp_xml, '/employee/id')        AS id,
       EXTRACTVALUE(emp_xml, '/employee/name')      AS name,
       EXTRACTVALUE(emp_xml, '/employee/role')      AS role,
       EXTRACTVALUE(emp_xml, '/employee/salary')    AS salary,
       EXTRACTVALUE(emp_xml, '/employee/department') AS department
FROM xml_employees;
--------------------------------------------------------------------------
// STEP 5 — USING XMLTABLE (BEST METHOD)
SELECT e.emp_id,
       x.id,
       x.name,
       x.role,
       x.salary,
       x.department
FROM xml_employees e,
     XMLTABLE('/employee'
       PASSING e.emp_xml
       COLUMNS
           id         NUMBER        PATH 'id',
           name       VARCHAR2(50)  PATH 'name',
           role       VARCHAR2(50)  PATH 'role',
           salary     NUMBER        PATH 'salary',
           department VARCHAR2(30)  PATH 'department'
     ) x
ORDER BY e.emp_id;
-------------------------------------------------------------------------
// STEP 6 — FILTER XML USING XMLTABLE
SELECT x.*
FROM xml_employees e,
     XMLTABLE('/employee'
       PASSING e.emp_xml
       COLUMNS
         id       NUMBER PATH 'id',
         name     VARCHAR2(50) PATH 'name',
         salary   NUMBER PATH 'salary'
     ) x
WHERE x.salary > 50000;
----------------------------------------------------------------------------
// STEP 7 — RETURN XML FRAGMENT (XMLQUERY)
SELECT emp_id,
       XMLQuery('/employee[salary>50000]'
                PASSING emp_xml
                RETURNING CONTENT).getClobVal() AS emp_xml_fragment
FROM xml_employees;
------------------------------------------------------------------
//




