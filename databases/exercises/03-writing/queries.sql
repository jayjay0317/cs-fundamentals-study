INSERT INTO "collections" ("id", "title", "accession_number", "acquired")
VALUES (1, 'Profusion of flowers', '56.257', '1956-04-12');

INSERT INTO "collections" ("id", "title", "accession_number", "acquired")
VALUES (2, 'Farmers working at dawn', '11.6152', '1911-08-03');

-- doesn't specify primary key
INSERT INTO "collections" ("title", "accession_number", "acquired")
VALUES ('Spring outing', '14.76', '1914-01-08');


-- insert multiple rows
INSERT INTO "collections" ("title", "accession_number", "acquired")
VALUES 
('Imaginative landscape', '56.496', NULL),
('Peonies and butterfly', '06.1889', '1906-01-01');

INSERT INTO "collections" ("title", "accession_number", "acquired")
SELECT "title", "accession_number", "acquired" FROM "temp";

DROP TABLE "temp";

DELETE FROM "collections" 
WHERE "title" = 'Spring outing';

DELETE FROM "collections" 
WHERE "acquired" IS NULL;

DELETE FROM "collections" 
WHERE "acquired" < '1909-01-01';

-- delete affiliation first
DELETE FROM "created" WHERE "artist_id" = (
    SELECT "id" FROM "artists" WHERE "name" = 'Unindentified artist'
);

-- delete primary key
DELETE FROM "artists" WHERE "name" = 'Unidentified artist';

UPDATE "created" SET "artist_id" = (
    SELECT "id" FROM "artists"
    WHERE "name" = 'Li Yin'
)
WHERE "collection_id" = (
    SELECT "id" FROM "collections"
    WHERE "title" = 'Farmers working at dawn'
);

-- remove whitespaces in beginning and end
UPDATE "votes" SET "title" = trim("title");

- uppercases every string
UPDATE "votes" SET "title" = upper("title");

UPDATE "votes" SET "title" = 'FARMERS WORKING AT DAWN'
WHERE "title" LIKE 'Fa%';

CREATE TRIGGER "sell"
BEFORE DELETE ON "collections"
FOR EACH ROW
BEGIN
    INSERT INTO "transactions" ("title", "action")
    VALUES (OLD."title", 'sold');
END;

CREATE TRIGGER "buy"
AFTER INSERT ON "collections"
FOR EACH ROW
BEGIN
    INSERT INTO "transactions" ("title", "action")
    VALUES (NEW."title", 'bought');
END;

-- Soft deletion: create "deleted" column
ALTER TABLE "collections" ADD COLUMN "deleted" INTEGER DEFAULT 0;

UPDATE "collections" SET "deleted" = 1 WHERE "title" = 'Farmers working at dawn';

SELECT * FROM "collections" WHERE "deleted" != 1;