// Create a Table to Store XML as Text
CREATE TABLE xml_text_store (
    id NUMBER PRIMARY KEY,
    xml_doc CLOB
);

// Insert XML Document as Text
INSERT INTO xml_text_store(id, xml_doc)
VALUES (1,
'<students>
    <student id="101">
        <name>Raja</name>
        <department>CSE</department>
        <year>3</year>
    </student>
</students>');

// Retrieve XML Text
SELECT xml_doc FROM xml_text_store WHERE id = 1;

DROP TABLE xml_text_store;
