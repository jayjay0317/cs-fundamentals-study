-- Lecture 3: Writing
-- Database: mfa.db
-- Source: Harvard CS50 SQL
-- Examples use different schemas and are intended to be run separately.

-- Insert rows
INSERT INTO "collections" ("id", "title", "accession_number", "acquired")
VALUES (1, 'Profusion of flowers', '56.257', '1956-04-12');

INSERT INTO "collections" ("id", "title", "accession_number", "acquired")
VALUES (2, 'Farmers working at dawn', '11.6152', '1911-08-03');

-- Insert a row with an automatically generated ID
INSERT INTO "collections" ("title", "accession_number", "acquired")
VALUES ('Spring outing', '14.76', '1914-01-08');

-- Insert multiple rows
INSERT INTO "collections" ("title", "accession_number", "acquired")
VALUES
('Imaginative landscape', '56.496', NULL),
('Peonies and butterfly', '06.1889', '1906-01-01');

-- Insert data from an imported staging table
INSERT INTO "collections" ("title", "accession_number", "acquired")
SELECT "title", "accession_number", "acquired" FROM "temp";

DROP TABLE "temp";

-- Delete rows based on conditions
DELETE FROM "collections"
WHERE "title" = 'Spring outing';

DELETE FROM "collections"
WHERE "acquired" IS NULL;

DELETE FROM "collections"
WHERE "acquired" < '1909-01-01';

-- Delete referencing rows before deleting the referenced artist
DELETE FROM "created" WHERE "artist_id" = (
    SELECT "id" FROM "artists" WHERE "name" = 'Unidentified artist'
);

DELETE FROM "artists" WHERE "name" = 'Unidentified artist';

-- Update a foreign key using subqueries
UPDATE "created" SET "artist_id" = (
    SELECT "id" FROM "artists"
    WHERE "name" = 'Li Yin'
)
WHERE "collection_id" = (
    SELECT "id" FROM "collections"
    WHERE "title" = 'Farmers working at dawn'
);

-- Remove leading and trailing spaces
UPDATE "votes" SET "title" = trim("title");

-- Convert strings to uppercase
UPDATE "votes" SET "title" = upper("title");

-- Standardize titles using pattern matching
UPDATE "votes" SET "title" = 'FARMERS WORKING AT DAWN'
WHERE "title" LIKE 'Fa%';

-- Log a transaction before deleting a collection
CREATE TRIGGER "sell"
BEFORE DELETE ON "collections"
FOR EACH ROW
BEGIN
    INSERT INTO "transactions" ("title", "action")
    VALUES (OLD."title", 'sold');
END;

-- Log a transaction after inserting a collection
CREATE TRIGGER "buy"
AFTER INSERT ON "collections"
FOR EACH ROW
BEGIN
    INSERT INTO "transactions" ("title", "action")
    VALUES (NEW."title", 'bought');
END;

-- Soft deletion: add a deletion flag
ALTER TABLE "collections" ADD COLUMN "deleted" INTEGER DEFAULT 0;

-- Mark a row as deleted
UPDATE "collections" SET "deleted" = 1
WHERE "title" = 'Farmers working at dawn';

-- Retrieve records that are not marked as deleted
SELECT * FROM "collections"
WHERE "deleted" != 1;