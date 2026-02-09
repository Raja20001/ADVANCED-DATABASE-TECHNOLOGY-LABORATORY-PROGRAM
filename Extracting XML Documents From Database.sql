SELECT EXTRACT(xml_doc, '/students/student/name')
FROM xml_data_store;


SELECT EXTRACTVALUE(xml_doc, '/student/name')
FROM xml_data_store;
