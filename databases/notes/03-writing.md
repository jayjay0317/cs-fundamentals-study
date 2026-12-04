# Lecture 3: Writing

## Inserting Data

`INSERT INTO` adds one or more rows to a table.

```sql
INSERT INTO table_name (column1, column2)
VALUES (value1, value2);
```

In SQLite, an ID is automatically generated when an `INTEGER PRIMARY KEY` is omitted during insertion.

Without `AUTOINCREMENT`, previously used IDs may be reused in certain circumstances.

## Importing CSV Files

CSV (Comma-Separated Values) is a text-based format for storing tabular data.

SQLite provides the `.import` CLI command for importing data from external files.

```text
.import --csv --skip 1 mfa.csv collections
```

- `--csv`: Interprets the input file as CSV.
- `--skip 1`: Skips the first row (typically the header).
- `mfa.csv`: The source file.
- `collections`: The destination table.

If the CSV file does not contain a primary key column, the data can first be imported into a staging table.

```text
.import --csv mfa.csv temp
```

If the destination table does not exist, SQLite creates it using the first row as column names.

The imported data can then be transferred into the target table using `INSERT INTO ... SELECT`, allowing SQLite to generate primary key values automatically.

```sql
INSERT INTO collections (title, accession_number, acquired)
SELECT title, accession_number, acquired
FROM temp;

DROP TABLE temp;
```

`.import` is a SQLite CLI command, not a standard SQL statement.

## Deleting Data

`DELETE FROM` removes rows that satisfy a specified condition.

```sql
DELETE FROM table_name
WHERE condition;
```

### Foreign Key Constraints

Deleting a referenced row may violate a foreign key constraint if other rows still reference it.

This can be handled by:

- Deleting referencing rows before deleting the referenced row.
- Defining an appropriate foreign key action.

```sql
FOREIGN KEY ("artist_id") REFERENCES "artists"("id")
ON DELETE CASCADE
```

`ON DELETE CASCADE` automatically deletes referencing rows when the referenced row is deleted.

Other foreign key actions include:

- `ON DELETE RESTRICT`: Prevents deletion while referencing rows exist.
- `ON DELETE SET NULL`: Sets referencing foreign key values to NULL.

These actions help maintain referential integrity.

In SQLite, foreign key enforcement must be enabled for these constraints to take effect.

```sql
PRAGMA foreign_keys = ON;
```

## Updating Data

`UPDATE` modifies existing rows.

```sql
UPDATE table_name
SET column1 = value1, column2 = value2
WHERE condition;
```

Useful string functions for data cleaning:

- `TRIM`: Removes leading and trailing spaces by default.
- `UPPER`: Converts strings to uppercase (ASCII by default in SQLite).

## Triggers

A trigger is a database object that automatically executes specified SQL statements in response to a database event.

Triggers can be associated with `INSERT`, `UPDATE`, or `DELETE` operations.

- `BEFORE`: Executes before the specified operation.
- `AFTER`: Executes after the specified operation.
- `FOR EACH ROW`: Executes the trigger for each affected row.

Example:

```sql
CREATE TRIGGER sell
BEFORE DELETE ON collections
FOR EACH ROW
BEGIN
    INSERT INTO transactions (title, action)
    VALUES (OLD.title, 'sold');
END;
```

### OLD and NEW

`OLD` and `NEW` provide access to row values within a trigger.

| Operation | OLD | NEW |
|---|---|---|
| INSERT | Not available | Inserted values |
| UPDATE | Original values | Updated values |
| DELETE | Deleted row values | Not available |

For example, `OLD.title` refers to the title of a row being deleted, while `NEW.title` refers to the title of a newly inserted row.

Triggers are useful for automatically maintaining audit logs, recording changes, and enforcing business rules.

However, excessive use of triggers can make database behavior harder to understand and maintain.

## Soft Deletion

Soft deletion marks a record as deleted without physically removing it from the database.

For example, a `deleted` column can be used to indicate whether a record is active.

```sql
ALTER TABLE collections
ADD COLUMN deleted INTEGER DEFAULT 0;

UPDATE collections
SET deleted = 1
WHERE title = 'Farmers working at dawn';

SELECT *
FROM collections
WHERE deleted = 0;
```

- `0`: Active record.
- `1`: Deleted record.

Soft deletion preserves historical data and allows deleted records to be recovered.

However, it requires additional storage and appropriate filtering when querying active records.