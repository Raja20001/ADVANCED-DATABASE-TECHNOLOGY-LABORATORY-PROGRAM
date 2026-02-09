------------------------------------------------------
-- STEP 1 : DROP TABLE IF EXISTS
------------------------------------------------------
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE xml_store_elements';
EXCEPTION
  WHEN OTHERS THEN NULL;
END;
/

------------------------------------------------------
-- STEP 2 : CREATE TABLE WITH XMLTYPE COLUMN
------------------------------------------------------
CREATE TABLE xml_store_elements (
  id NUMBER PRIMARY KEY,
  xml_doc XMLTYPE
);

------------------------------------------------------
-- STEP 3 : INSERT XML DATA USING XMLTYPE.createXML()
------------------------------------------------------
INSERT INTO xml_store_elements (id, xml_doc) VALUES (
  1,
  XMLTYPE.createXML('<student>
                       <id>101</id>
                       <name>Raja</name>
                       <dept>CSE</dept>
                       <marks>89</marks>
                     </student>')
);

INSERT INTO xml_store_elements (id, xml_doc) VALUES (
  2,
  XMLTYPE.createXML('<student>
                       <id>102</id>
                       <name>Dhivakar</name>
                       <dept>IT</dept>
                       <marks>92</marks>
                     </student>')
);

COMMIT;

------------------------------------------------------
-- STEP 4 : DISPLAY RAW XML (CORRECT NOTATION)
------------------------------------------------------
SELECT id,
       XMLTYPE.getStringVal(xml_doc) AS xml_text
FROM xml_store_elements
ORDER BY id;

------------------------------------------------------
-- STEP 5 : EXTRACT VALUES USING EXTRACTVALUE()
------------------------------------------------------
SELECT
  id,
  EXTRACTVALUE(xml_doc, '/student/id')     AS student_id,
  EXTRACTVALUE(xml_doc, '/student/name')   AS name,
  EXTRACTVALUE(xml_doc, '/student/dept')   AS department,
  EXTRACTVALUE(xml_doc, '/student/marks')  AS marks
FROM xml_store_elements
ORDER BY id;

------------------------------------------------------
-- STEP 6 : GET ENTIRE XML AS CLOB
------------------------------------------------------
SELECT
  id,
  XMLTYPE.getClobVal(xml_doc) AS full_xml
FROM xml_store_elements;
