ALTER TABLE business
    RENAME COLUMN address TO street;

ALTER TABLE client
    RENAME COLUMN address TO street;
