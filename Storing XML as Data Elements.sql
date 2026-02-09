// Create XMLType Table
CREATE TABLE xml_data_store OF XMLTYPE;
// Insert XML 
INSERT INTO xml_data_store VALUES (
    XMLTYPE('<student id="101">
                <name>Raja</name>
                <department>CSE</department>
                <year>3</year>
            </student>')
);
// Retrieve XML
SELECT VALUE(x) FROM xml_data_store x;
