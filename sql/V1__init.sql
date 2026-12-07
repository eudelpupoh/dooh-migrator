CREATE TABLE app_info (
    key   TEXT PRIMARY KEY,
    value TEXT NOT NULL
);

INSERT INTO app_info (key, value)
VALUES ('schema_version', '1');
