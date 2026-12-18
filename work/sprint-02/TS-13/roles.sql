CREATE ROLE s2_reader NOLOGIN;
CREATE ROLE s2_editor NOLOGIN;

GRANT USAGE ON SCHEMA s2_ts TO s2_reader, s2_editor;
GRANT SELECT ON s2_ts.inventory TO s2_reader;
GRANT SELECT, INSERT, UPDATE ON s2_ts.inventory TO s2_editor;