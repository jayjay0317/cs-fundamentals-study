-- Lecture 2: Designing
-- Database: mbta.db
-- Source: Harvard CS50 SQL

/*
Initial schema and table alteration exercises.
These examples represent different stages of database design.

-- Create a table with a primary key
CREATE TABLE "riders" (
    "id" INTEGER,
    "name" TEXT,
    PRIMARY KEY("id")
);

-- Create a table with column constraints
CREATE TABLE "stations" (
    "id" INTEGER,
    "name" TEXT NOT NULL UNIQUE,
    "line" TEXT NOT NULL,
    PRIMARY KEY("id")
);

-- Define a composite primary key
CREATE TABLE "visits" (
    "rider_id" INTEGER,
    "station_id" INTEGER,
    PRIMARY KEY("rider_id", "station_id")
);

-- Define foreign key relationships
CREATE TABLE "visits" (
    "rider_id" INTEGER,
    "station_id" INTEGER,
    FOREIGN KEY("rider_id") REFERENCES "riders"("id"),
    FOREIGN KEY("station_id") REFERENCES "stations"("id")
);

-- Drop a table
DROP TABLE "riders";

-- Rename a table
ALTER TABLE "visits" RENAME TO "swipes";

-- Add a column
ALTER TABLE "swipes" ADD COLUMN "ttpe" TEXT;

-- Rename a column
ALTER TABLE "swipes" RENAME COLUMN "ttpe" TO "type";

-- Drop a column
ALTER TABLE "swipes" DROP COLUMN "type";
*/

-- Final database schema

-- Store transit card information
CREATE TABLE "cards" (
    "id" INTEGER,
    PRIMARY KEY("id")
);

-- Store station information
CREATE TABLE "stations" (
    "id" INTEGER,
    "name" TEXT NOT NULL UNIQUE,
    "line" TEXT NOT NULL,
    PRIMARY KEY("id")
);

-- Store card transactions with constraints
CREATE TABLE "visits" (
    "id" INTEGER,
    "card_id" INTEGER,
    "station_id" INTEGER,
    "type" TEXT NOT NULL CHECK("type" IN ('enter', 'exit', 'deposit')),
    "datetime" NUMERIC NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "amount" NUMERIC NOT NULL CHECK("amount" != 0),
    PRIMARY KEY("id"),
    FOREIGN KEY("card_id") REFERENCES "cards"("id"),
    FOREIGN KEY("station_id") REFERENCES "stations"("id")
);