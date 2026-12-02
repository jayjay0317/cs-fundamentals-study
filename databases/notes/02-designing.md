# Lecture 2: Designing

## Normalization

Normalization is the process of organizing data into related tables to reduce unnecessary redundancy and improve data integrity.

For example, instead of repeatedly storing a rider's name for every station visit, we can separate the data into three tables:

- `riders`: Stores rider information.
- `stations`: Stores station information.
- `visits`: Stores relationships between riders and stations using their IDs.

Benefits of normalization:

- Reduces unnecessary data duplication.
- Improves data consistency.
- Reduces insertion, update, and deletion anomalies.
- Makes data easier to maintain.

However, normalized databases may require additional joins when retrieving related information.

## Creating Tables

`CREATE TABLE` defines a new table, including its columns, data types, and constraints.

SQLite CLI commands:

- `.schema`: Displays the definitions of database objects.
- `.schema table_name`: Displays the schema of a specific table.

## Storage Classes

In SQLite, storage classes are associated with individual values rather than columns.

| Storage Class | Description |
|---|---|
| `NULL` | A missing or unknown value. |
| `INTEGER` | A signed integer. |
| `REAL` | A floating-point number. |
| `TEXT` | A text string. |
| `BLOB` | Binary data (Binary Large Object). |

SQLite uses variable-length storage for integers depending on their values.

Integers are represented exactly within their supported range, whereas floating-point numbers may introduce rounding errors.

## Type Affinity

Type affinity is associated with a column and determines its preferred storage class.

SQLite supports five type affinities:

- `TEXT`
- `NUMERIC`
- `INTEGER`
- `REAL`
- `BLOB`

Unlike PostgreSQL, SQLite generally uses flexible typing. A column's type affinity recommends how values should be stored rather than strictly enforcing a single data type.

For example, a column with `INTEGER` affinity may still store text if the value cannot be converted to an integer and no other constraint prevents it.

## SQL Script Files

Instead of entering SQL statements individually in the SQLite CLI, they can be saved in a `.sql` file and executed together.

To create or open a SQL file in VS Code from the terminal:

```bash
code schema.sql
```

To execute the SQL statements in the file from within the SQLite CLI:

```text
.read schema.sql
```

- `code` is a terminal command that opens a file in VS Code.
- `.read` is a SQLite CLI command that executes statements from a file against the currently opened database.
- Neither command is part of standard SQL.

Using SQL script files makes database schemas easier to modify, reproduce, and manage with version control.

## Constraints

Constraints enforce rules on data stored in a database and help maintain data integrity.

### Table Constraints

- `PRIMARY KEY`: Uniquely identifies each row.
- `FOREIGN KEY`: Ensures that non-NULL reference values correspond to an existing referenced key when foreign key enforcement is enabled.
- A composite primary key consists of multiple columns whose combined values identify each row.

```sql
PRIMARY KEY ("id")
```

```sql
FOREIGN KEY ("rider_id") REFERENCES "riders"("id")
```

### Column Constraints

| Constraint | Description |
|---|---|
| `CHECK` | Rejects values that violate a specified condition. |
| `DEFAULT` | Provides a default value when no value is specified. |
| `NOT NULL` | Prevents NULL values. |
| `UNIQUE` | Prevents duplicate non-NULL values. |

A foreign key does not automatically enforce `NOT NULL` or `UNIQUE`.

SQLite also has exceptions to the standard rule that primary key columns cannot contain NULL values.

Foreign key enforcement can be enabled using:

```sql
PRAGMA foreign_keys = ON;
```

## Altering Tables

- `DROP TABLE`: Deletes an existing table and its data.
- `ALTER TABLE ... RENAME TO`: Renames a table.
- `ALTER TABLE ... ADD COLUMN`: Adds a new column.
- `ALTER TABLE ... RENAME COLUMN`: Renames a column.
- `ALTER TABLE ... DROP COLUMN`: Removes a column.

## Timestamps

`CURRENT_TIMESTAMP` returns the current date and time.

In SQLite, it uses UTC and can be used as a default value when creating a table.