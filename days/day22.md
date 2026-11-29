# Day 16 — 13 July 2026

## Transactions and Data Definition

We studied database transactions and the commands used to control them. COMMIT makes the changes in the current transaction permanent, while ROLLBACK discards uncommitted changes. SAVEPOINT allows us to mark a position within a transaction so that we can roll back to that point instead of undoing everything.

We then moved towards data definition using commands such as CREATE, ALTER, DROP and TRUNCATE. These commands change the structure of database objects or remove their contents. We discussed how DDL statements differ from DML statements, which work with the data stored inside tables.

This distinction was important because changing a table's structure is not the same operation as inserting or updating a record.
