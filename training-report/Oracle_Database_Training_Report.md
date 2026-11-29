# INDUSTRIAL TRAINING REPORT
## Oracle Database, SQL, PL/SQL and Oracle Forms 6i

**Training Period:** 22 June 2026 – 22 July 2026  
**Organisation:** Ralson Tyres  
**Training Hours:** 10:00 a.m. – 1:00 p.m.  
**Technical Guidance:** Manik  
**Primary Database Environment:** Oracle Database 10g with Oracle SQL Developer  
**Additional Technology:** Oracle Forms 6i  

---

## Abstract

This report presents the knowledge and practical understanding developed during industrial training in Oracle database technologies. The training was undertaken to understand how relational databases are structured, how information is retrieved and maintained through SQL, and how database operations can be organised into reusable procedural programs using PL/SQL. The later part of the training also introduced Oracle Forms 6i and its use in developing data-entry interfaces for a supply-chain-related workflow.

The work began with an introduction to relational database concepts and the Oracle environment. It then progressed towards writing SQL queries, defining database objects, manipulating records, applying constraints, combining information from multiple tables, and using functions and subqueries to retrieve meaningful results. Transaction management and database objects such as views, sequences and indexes were also studied. The learning was subsequently extended to PL/SQL, where SQL statements could be combined with procedural constructs such as variables, conditions, loops and cursors.

An important part of the training was understanding that a database application is not limited to storing records. It must also maintain data integrity, support users performing day-to-day operations, and provide a controlled method of interacting with information. The introduction to Oracle Forms 6i helped connect the database concepts with an application-level workflow. This report documents the concepts studied, the practical direction of the training, the observations made and the technical understanding acquired.

---

# CHAPTER 1 – INTRODUCTION

## 1.1 Background

Almost every organisation maintains information that must be stored, updated and retrieved in a reliable manner. In a manufacturing organisation, for example, information may relate to employees, departments, suppliers, materials, purchase orders, inventory, production and dispatch. Maintaining such information through disconnected files or manual records can become difficult as the volume of data increases. The same information may be required by different departments, and an update made in one place may need to be reflected elsewhere.

A Database Management System (DBMS) provides a structured way of storing and managing such information. Instead of treating every record as an independent file, a relational database organises data into tables and establishes relationships between them. This makes it possible to retrieve related information, enforce rules and maintain consistency.

Oracle Database is a relational database management system that provides facilities for defining database structures, manipulating data, controlling access and executing procedural logic. SQL is the primary language used to communicate with the database. It allows a user or application to describe the information required without having to specify the low-level method by which the database retrieves it.

The objective of learning Oracle SQL was therefore not simply to memorise commands. It was to understand how data is represented, how tables are related, how queries are constructed and how database rules are enforced. These concepts form the foundation of many information systems used in business and industry.

## 1.2 Training Context

The industrial training was undertaken at Ralson Tyres from 22 June 2026 to 22 July 2026, excluding weekends. The training sessions were conducted between 10:00 a.m. and 1:00 p.m., under the guidance of Manik.

The initial part of the training focused on understanding the Oracle database environment and learning SQL through Oracle SQL Developer. The reference material provided for the SQL portion was *Introduction to Oracle9i: SQL – Student Guide, Volume 1*. Although the training environment was based on Oracle Database 10g, the Oracle9i material provided a useful foundation for the core SQL concepts covered. The relational model, standard SQL statements, joins, functions, subqueries, data manipulation and database constraints remain relevant to understanding Oracle database work.

The training later moved beyond query writing. PL/SQL was introduced to explain how database operations can be organised into procedural blocks. Oracle Forms 6i was also introduced as a way of building a user-facing data-entry interface. The application context discussed during this stage was related to supply-chain data entry.

## 1.3 Objectives of Training

The main objectives of the training were:

1. To understand the basic architecture and purpose of a relational database management system.
2. To become familiar with the Oracle database environment and Oracle SQL Developer.
3. To learn how to retrieve information using SQL `SELECT` statements.
4. To apply conditions, sorting, functions, joins, grouping and subqueries while retrieving data.
5. To understand Data Definition Language (DDL) and Data Manipulation Language (DML).
6. To create and modify database objects while maintaining data integrity through constraints.
7. To understand database transactions and the use of `COMMIT` and `ROLLBACK`.
8. To study database objects such as views, sequences and indexes.
9. To understand the purpose and structure of PL/SQL programs.
10. To become familiar with Oracle Forms 6i and its role in database-oriented data-entry applications.

## 1.4 Scope of Work

The scope of this report is limited to the database concepts and technologies covered during the training. It includes the relational database model, SQL query construction, data manipulation, schema definition, constraints, transaction control, PL/SQL fundamentals and an introduction to Oracle Forms 6i.

The report does not claim that every feature available in Oracle Database 10g was studied or implemented. The focus is on the topics that formed part of the learning process and on explaining their purpose in a practical database environment.

## 1.5 Organisation of the Report

Chapter 1 introduces the training and establishes its objectives. Chapter 2 explains the technical concepts studied, beginning with relational database fundamentals and progressing through SQL, PL/SQL and Oracle Forms 6i. Chapter 3 discusses the learning outcomes and technical observations. Chapter 4 concludes the report by summarising the knowledge acquired and its relevance to database application development.

---

# CHAPTER 2 – TECHNICAL WORK AND LEARNING UNDERTAKEN

## 2.1 Introduction to the Oracle Database Environment

The first step in working with a database is understanding the environment through which it is accessed. Oracle Database is the database server that stores and manages the information. A client application provides an interface through which a user can connect to the server and execute database statements.

During the SQL portion of the training, Oracle SQL Developer was used as the primary interface. SQL Developer provides a graphical environment for creating database connections, writing SQL statements, executing queries and viewing their results. It also provides access to database objects and their definitions.

It is useful to distinguish between the database server and the client tool. SQL Developer does not itself act as the database in which the information is stored. It sends SQL statements to the connected Oracle Database instance, which processes the statements and returns the result. This distinction becomes important when diagnosing connection problems or understanding where a database operation is actually performed.

The training began with the basic process of connecting to the database and becoming familiar with the SQL worksheet. A query could be written in the worksheet, executed and its output examined in the result panel. This provided a practical environment for gradually learning SQL syntax.

## 2.2 Relational Database Fundamentals

### 2.2.1 What is a Database?

A database is an organised collection of related information. Its purpose is to make data available in a consistent and manageable form. A database system generally provides facilities for storing records, retrieving them, modifying them and controlling access.

A DBMS acts as the software layer responsible for managing the database. It provides mechanisms for defining structures, executing queries, enforcing rules and controlling concurrent access. Oracle Database is an example of such a system.

### 2.2.2 The Relational Model

The relational model represents information in the form of relations, commonly presented as tables. A table consists of rows and columns. Each row represents an individual record, while each column represents an attribute of that record.

For example, an `EMPLOYEES` table may contain employee identification numbers, names, job titles, salaries and department identifiers. A `DEPARTMENTS` table may contain department identifiers and department names. Instead of repeating the department name in every employee record, the employee table can store a department identifier that refers to the corresponding department.

This arrangement reduces unnecessary repetition and provides a logical relationship between the two tables.

### 2.2.3 Important Relational Terminology

The following terms are frequently used while working with relational databases:

- **Table:** A collection of related records arranged in rows and columns.
- **Row:** A single record in a table. It is also called a tuple.
- **Column:** An attribute that describes a particular property of the records.
- **Primary key:** A column, or combination of columns, that uniquely identifies each row.
- **Foreign key:** A column, or combination of columns, that refers to a key in another table.
- **Candidate key:** An attribute or set of attributes capable of uniquely identifying a row.
- **NULL:** A marker indicating that a value is missing, unknown or not applicable.

Understanding these terms is necessary before writing queries because SQL statements operate on tables and their relationships.

### 2.2.4 Entity-Relationship Modelling

Before creating tables, it is useful to identify the entities involved in the system and the relationships between them. Entity-Relationship (ER) modelling provides a conceptual representation of this structure.

An entity represents something about which information must be maintained, such as an employee, department, supplier or product. Attributes describe the properties of an entity. Relationships describe how entities are associated.

For example, one department may have many employees, while each employee may belong to one department. This is a one-to-many relationship. When translated into a relational database, the department identifier can be stored as a foreign key in the employee table.

ER modelling helps establish the database structure before implementation. It also helps identify unnecessary duplication and relationships that need to be represented explicitly.

## 2.3 Introduction to SQL

Structured Query Language (SQL) is used to communicate with a relational database. It provides statements for retrieving data, defining database structures, manipulating records and controlling transactions.

SQL statements are commonly grouped according to their purpose:

| Category | Purpose | Common statements |
|---|---|---|
| DQL | Retrieve information | `SELECT` |
| DML | Insert, modify and remove records | `INSERT`, `UPDATE`, `DELETE`, `MERGE` |
| DDL | Define or modify database objects | `CREATE`, `ALTER`, `DROP`, `TRUNCATE` |
| DCL | Control permissions | `GRANT`, `REVOKE` |
| TCL | Control transactions | `COMMIT`, `ROLLBACK`, `SAVEPOINT` |

The classification provides a useful way to understand the role of each statement. For example, creating a table changes the database structure, whereas inserting a record changes the data stored inside that structure.

## 2.4 Retrieving Data Using the SELECT Statement

The `SELECT` statement is one of the most frequently used SQL statements. It is used to retrieve information from one or more tables. A basic query identifies the columns that are required and the table from which the information should be obtained.

```sql
SELECT employee_id, first_name, salary
FROM employees;
```

This query retrieves the employee identifier, first name and salary from the `EMPLOYEES` table. It does not modify the table. It simply returns the requested information.

### 2.4.1 Selecting All Columns

The asterisk (`*`) can be used to retrieve all columns from a table.

```sql
SELECT *
FROM employees;
```

This is convenient when inspecting a table or learning its structure. However, when writing queries for a particular requirement, specifying the required columns is generally clearer. It also avoids retrieving information that is not needed.

### 2.4.2 Selecting Specific Columns

A query can retrieve only the columns relevant to the task.

```sql
SELECT first_name, last_name
FROM employees;
```

The order in which columns are written in the `SELECT` clause determines the order in which they appear in the output. This is useful when preparing readable query results.

### 2.4.3 Arithmetic Expressions

SQL can perform arithmetic operations while retrieving data. The operators `+`, `-`, `*` and `/` can be used in expressions.

```sql
SELECT employee_id, salary, salary * 12 AS annual_salary
FROM employees;
```

In this example, the annual salary is calculated from the monthly salary. The expression does not create a new column in the underlying table. It calculates a value for the query result.

Operator precedence determines the order in which arithmetic operations are evaluated. Parentheses can be used to make the intended order explicit and to avoid ambiguity.

### 2.4.4 Column Aliases

A column alias provides a temporary heading for a column or expression in the query output.

```sql
SELECT salary * 12 AS annual_salary
FROM employees;
```

The alias improves readability, particularly when the selected expression would otherwise produce an unclear heading. An alias changes the displayed heading for that query; it does not rename the actual database column.

### 2.4.5 Concatenation and Literal Values

The concatenation operator (`||`) combines character values.

```sql
SELECT first_name || ' ' || last_name AS full_name
FROM employees;
```

Literal character strings can also be included in a query. They are enclosed in single quotation marks. In the example, the space between the first and last names is a literal value used to format the output.

### 2.4.6 Duplicate Rows and DISTINCT

A query may return duplicate values when multiple records contain the same value in the selected column. The `DISTINCT` keyword removes duplicate rows from the query result.

```sql
SELECT DISTINCT department_id
FROM employees;
```

This query returns each department identifier only once. `DISTINCT` affects the result of the query and does not delete duplicate records from the underlying table.

## 2.5 Restricting and Sorting Data

Retrieving every row from a table is not always useful. Most practical requirements ask for a specific subset of information. SQL provides the `WHERE` clause to restrict the rows returned by a query.

```sql
SELECT employee_id, first_name, salary
FROM employees
WHERE salary > 5000;
```

The condition is evaluated for each row, and only the rows satisfying it are included in the result.

### 2.5.1 Comparison Operators

Comparison conditions are used to compare values. Common operators include:

| Operator | Meaning |
|---|---|
| `=` | Equal to |
| `<>` or `!=` | Not equal to |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal to |
| `<=` | Less than or equal to |

These conditions can be used with numeric, character and date values, subject to the data type and comparison rules.

### 2.5.2 BETWEEN, IN and LIKE

SQL provides additional conditions that make queries easier to write.

`BETWEEN` checks whether a value falls within an inclusive range.

```sql
SELECT employee_id, salary
FROM employees
WHERE salary BETWEEN 3000 AND 6000;
```

`IN` checks whether a value matches any value in a specified list.

```sql
SELECT employee_id, department_id
FROM employees
WHERE department_id IN (10, 20, 30);
```

`LIKE` is used for pattern matching in character data. The percent sign (`%`) represents zero or more characters, while the underscore (`_`) represents a single character.

```sql
SELECT first_name
FROM employees
WHERE first_name LIKE 'A%';
```

This query retrieves names beginning with the letter A.

### 2.5.3 Handling NULL Values

A `NULL` value is not the same as zero, an empty string or a blank space. It represents missing, unknown or inapplicable information. Because a NULL value does not behave like an ordinary value, it must be tested using `IS NULL` or `IS NOT NULL`.

```sql
SELECT employee_id, commission_pct
FROM employees
WHERE commission_pct IS NULL;
```

Using `= NULL` is not the correct way to test for NULL values. This distinction is important because ordinary comparison operations involving NULL produce an unknown logical result rather than a normal true or false result.

### 2.5.4 Logical Operators

Conditions can be combined using `AND`, `OR` and `NOT`.

- `AND` requires all connected conditions to be true.
- `OR` requires at least one connected condition to be true.
- `NOT` reverses the logical result of a condition.

```sql
SELECT employee_id, salary, department_id
FROM employees
WHERE salary > 5000
  AND department_id = 20;
```

When multiple logical operators are used in the same query, precedence rules determine how the conditions are evaluated. Parentheses should be used when they make the intended logic clearer.

### 2.5.5 Sorting Results with ORDER BY

The `ORDER BY` clause sorts the rows returned by a query. By default, sorting is ascending. The `DESC` keyword specifies descending order.

```sql
SELECT employee_id, first_name, salary
FROM employees
ORDER BY salary DESC;
```

More than one column can be used for sorting. In that case, the first column determines the primary order, and subsequent columns are used when values in the earlier columns are equal.

Sorting is performed on the query result. It does not change the physical order of records stored in the table.

## 2.6 SQL Functions

SQL functions allow values to be processed as part of a query. They are useful for formatting output, performing calculations, converting data types and handling missing values.

Two broad categories are single-row functions and group functions. A single-row function operates on an individual row and returns a result for that row. A group function operates on a set of rows and returns a single result for the group.

### 2.6.1 Character Functions

Character functions manipulate character data. Case-manipulation functions include:

- `UPPER`: Converts character data to uppercase.
- `LOWER`: Converts character data to lowercase.
- `INITCAP`: Converts the first letter of each word to uppercase.

Character-manipulation functions include operations such as `LENGTH`, `SUBSTR`, `INSTR`, `LPAD`, `RPAD`, `TRIM` and `REPLACE`. They help retrieve or format a particular portion of a character value.

### 2.6.2 Number Functions

Number functions perform operations on numeric values. Important examples include:

- `ROUND`: Rounds a number to a specified number of decimal places.
- `TRUNC`: Truncates a number without rounding it.
- `MOD`: Returns the remainder after division.

Although `ROUND` and `TRUNC` may sometimes produce the same output, their behaviour is different. Rounding considers the next digit, whereas truncation simply removes digits beyond the specified position.

### 2.6.3 Working with Dates

Date values are important in applications involving joining dates, order dates, delivery dates and transaction records. Oracle supports date arithmetic and date functions.

For example, adding a number to a date adds that number of days. Subtracting one date from another returns the difference in days. Functions such as `SYSDATE`, `MONTHS_BETWEEN`, `ADD_MONTHS`, `NEXT_DAY` and `LAST_DAY` provide additional ways of working with dates.

### 2.6.4 Conversion Functions

Different data types cannot always be used interchangeably. Conversion functions allow a value to be converted from one data type to another.

Oracle may perform implicit conversion in certain situations. However, explicit conversion is generally clearer because the programmer specifies the intended conversion.

Common conversion functions include:

- `TO_CHAR`: Converts a number or date to character data.
- `TO_NUMBER`: Converts character data to a number.
- `TO_DATE`: Converts character data to a date using a specified format model.

Date format models are important because the same date can be displayed in different formats. Explicit formatting helps avoid ambiguity when dates are entered or displayed.

### 2.6.5 General and Conditional Functions

Functions such as `NVL`, `NVL2`, `NULLIF` and `COALESCE` provide ways to handle NULL values.

`NVL` replaces a NULL expression with a specified alternative value. `NVL2` returns one value when the expression is not NULL and another when it is NULL. `NULLIF` returns NULL when two expressions are equal. `COALESCE` returns the first non-NULL expression in its argument list.

Conditional expressions can also be written using `CASE`. This allows a query to return different values depending on the conditions specified.

```sql
SELECT employee_id,
       salary,
       CASE
         WHEN salary >= 10000 THEN 'High'
         WHEN salary >= 5000 THEN 'Medium'
         ELSE 'Standard'
       END AS salary_category
FROM employees;
```

The `CASE` expression makes it possible to introduce conditional logic directly into a SQL query. Oracle also provides the `DECODE` function for conditional comparisons.

## 2.7 Retrieving Data from Multiple Tables

In a relational database, information is usually distributed across related tables. A query may therefore need to combine records from more than one table. Joins provide a way to retrieve related information based on a relationship between columns.

For example, an employee record may contain a department identifier, while the department name is stored in a separate table. A join can combine the two tables to display the employee's name along with the department name.

### 2.7.1 Cartesian Product

A Cartesian product is produced when every row of one table is combined with every row of another table. If the first table contains `m` rows and the second contains `n` rows, the result contains `m × n` combinations.

A Cartesian product is not normally the intended result when joining related business tables. It may occur when a join condition is missing. Understanding this behaviour helps identify queries that return unexpectedly large result sets.

### 2.7.2 Equijoins

An equijoin uses an equality condition to match related columns.

```sql
SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM employees e
JOIN departments d
  ON e.department_id = d.department_id;
```

The table aliases `e` and `d` make the query shorter and help identify which table a column belongs to. Qualifying column names is particularly important when two tables contain columns with the same name.

### 2.7.3 Nonequijoins

A nonequijoin uses a comparison condition other than equality. For example, an employee's salary may be compared against a range of salary grades stored in another table.

This type of join is useful when the relationship between two tables is based on a range or inequality rather than matching identifiers.

### 2.7.4 Outer Joins

An inner join returns rows for which the join condition is satisfied. An outer join can also preserve rows from one or both tables when a matching row is not available in the other table.

The main types are:

- `LEFT OUTER JOIN`: Preserves all rows from the left table.
- `RIGHT OUTER JOIN`: Preserves all rows from the right table.
- `FULL OUTER JOIN`: Preserves rows from both tables, including unmatched rows.

Outer joins are useful when the absence of a related record is itself meaningful. For example, a report may need to display every department even when no employee has been assigned to it.

### 2.7.5 Self Joins

A self join joins a table to itself. It is useful when records in the same table are related to other records in that table. An employee table may, for example, contain a manager identifier that refers to another employee. A self join can display an employee alongside the name of the employee who manages them.

### 2.7.6 SQL:1999 Join Syntax

The training reference also introduces the SQL:1999 join syntax. It includes `CROSS JOIN`, `NATURAL JOIN`, `JOIN ... USING` and `JOIN ... ON`. The `ON` clause is particularly useful because it makes the join condition explicit.

Using standard join syntax improves readability and separates the relationship between tables from additional filtering conditions.

## 2.8 Aggregating Data Using Group Functions

A database query does not always need to return individual records. In many cases, the requirement is to calculate a summary, such as the average salary, total sales, number of employees or highest order value.

Group functions perform calculations over a set of rows. Common functions include:

| Function | Purpose |
|---|---|
| `AVG` | Calculates the average |
| `SUM` | Calculates the total |
| `MIN` | Returns the minimum value |
| `MAX` | Returns the maximum value |
| `COUNT` | Counts rows or non-NULL values, depending on the expression |

For example:

```sql
SELECT AVG(salary), MAX(salary), MIN(salary)
FROM employees;
```

This query returns summary values rather than one result for every employee.

### 2.8.1 GROUP BY

The `GROUP BY` clause divides rows into groups based on one or more columns. Group functions are then calculated separately for each group.

```sql
SELECT department_id, AVG(salary)
FROM employees
GROUP BY department_id;
```

The result contains one row for each department represented in the data, along with its average salary.

### 2.8.2 HAVING

The `WHERE` clause filters individual rows before grouping. The `HAVING` clause filters groups after the grouping operation has been performed.

```sql
SELECT department_id, AVG(salary)
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 5000;
```

This query first forms groups by department and calculates the average salary for each group. It then displays only those groups whose average salary exceeds the specified value.

The distinction between `WHERE` and `HAVING` is important. A condition that applies to individual records generally belongs in `WHERE`, while a condition that applies to an aggregate result belongs in `HAVING`.

### 2.8.3 NULL Values in Group Functions

Group functions generally ignore NULL values, with `COUNT(*)` being an important exception because it counts rows. If NULL values need to be treated as a particular value during a calculation, a function such as `NVL` can be used.

This behaviour should be considered when interpreting aggregate results. An average calculated over non-NULL values may not represent the average of every row if some values are missing.

## 2.9 Subqueries

A subquery is a query written inside another SQL statement. It is useful when the result of one query is required as an input to another query.

For example, consider a requirement to find employees who earn more than the average salary. The average salary must first be calculated, and then each employee's salary can be compared against that result.

```sql
SELECT employee_id, first_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);
```

The inner query calculates the average salary. The outer query uses that value to identify the employees who earn more than the average.

### 2.9.1 Single-Row Subqueries

A single-row subquery returns one row. It can be used with single-row comparison operators such as `=`, `>`, `<`, `>=` and `<=`.

### 2.9.2 Multiple-Row Subqueries

A multiple-row subquery returns more than one row. Operators such as `IN`, `ANY` and `ALL` are used to compare a value against the returned set.

The `IN` operator checks whether a value matches any value in the result. `ANY` and `ALL` provide more specific comparison behaviour when a subquery returns multiple values.

### 2.9.3 Subquery Guidelines and NULL Behaviour

The number of rows returned by a subquery determines which comparison operators are appropriate. Using a single-row operator with a subquery that returns multiple rows can result in an error.

NULL values also require attention. In particular, `NOT IN` may produce unexpected results when the subquery result contains NULL because comparisons involving NULL evaluate to an unknown logical state.

Subqueries make SQL expressive, but they should be written with an understanding of their returned rows and data types.

## 2.10 Data Manipulation Language

After learning how to retrieve information, the next requirement is to understand how records are added, changed and removed. These operations are performed through Data Manipulation Language.

### 2.10.1 INSERT

The `INSERT` statement adds a new row to a table.

```sql
INSERT INTO departments (department_id, department_name)
VALUES (50, 'Research');
```

Specifying the column names makes the statement easier to understand and reduces the risk of inserting values into the wrong positions. Values must be compatible with the data types and constraints of the corresponding columns.

### 2.10.2 UPDATE

The `UPDATE` statement modifies existing rows.

```sql
UPDATE employees
SET salary = salary * 1.05
WHERE department_id = 50;
```

The `WHERE` clause is particularly important in an update operation. Without it, every row in the table may be updated. Before executing an update, it is good practice to inspect the rows that satisfy the intended condition.

### 2.10.3 DELETE

The `DELETE` statement removes rows from a table.

```sql
DELETE FROM employees
WHERE employee_id = 120;
```

As with `UPDATE`, the `WHERE` clause controls which records are affected. If it is omitted, all rows are deleted, although the table structure remains.

### 2.10.4 MERGE

The `MERGE` statement combines conditional insert and update behaviour. It is commonly used when data from a source must be synchronised with a target table. Depending on whether a matching record exists, the statement can update an existing row or insert a new one.

This is useful in situations where records are periodically imported or reconciled from another source.

## 2.11 Database Transactions

A transaction is a logical unit of database work. It may contain one or more SQL statements that together represent a meaningful operation. Transaction control is important because a database must not be left in an inconsistent state when only part of an operation is completed.

The main transaction control statements studied were `COMMIT`, `ROLLBACK` and `SAVEPOINT`.

- `COMMIT` makes the changes in the current transaction permanent.
- `ROLLBACK` reverses uncommitted changes.
- `SAVEPOINT` marks a position within a transaction to which a partial rollback can be performed.

For example, while transferring an amount between two accounts, one account must be debited and the other credited. Both operations belong to the same logical transaction. If one operation succeeds but the other fails, the database should not retain only half of the transfer.

This illustrates why transaction management is not merely a set of commands. It is a mechanism for preserving correctness when several database operations depend on one another.

### 2.11.1 Read Consistency and Locking

The training material also introduces read consistency and locking. Read consistency ensures that a query observes a consistent view of the data according to Oracle's transaction model. Locking coordinates concurrent operations so that users do not unintentionally interfere with one another.

These concepts become increasingly important when a database is accessed by several users at the same time. A database application must account for concurrent updates rather than assuming that only one person is working with the records.

## 2.12 Data Definition Language and Table Management

DDL statements are used to create and modify the structure of database objects. Tables are among the most important database objects because they hold the records used by the application.

### 2.12.1 Creating a Table

The `CREATE TABLE` statement defines a new table and its columns.

```sql
CREATE TABLE departments (
    department_id   NUMBER(4),
    department_name VARCHAR2(30),
    location_id     NUMBER(4)
);
```

Each column is defined with a name and a data type. The data type determines what kind of value can be stored and, where applicable, the permitted precision or length.

### 2.12.2 Oracle Data Types

Common Oracle data types include:

- `CHAR`: Fixed-length character data.
- `VARCHAR2`: Variable-length character data.
- `NUMBER`: Numeric data, with optional precision and scale.
- `DATE`: Date and time values.
- `TIMESTAMP`: Date and time values with fractional-second precision.
- `CLOB`: Large character data.
- `BLOB`: Binary large objects.

Selecting suitable data types is an important part of database design. A column intended to store a monetary value should not be defined as character data merely because the value may be displayed with a currency symbol. The stored representation and the displayed representation serve different purposes.

### 2.12.3 ALTER TABLE

The `ALTER TABLE` statement modifies an existing table. It can be used to add columns, modify column definitions and remove columns.

```sql
ALTER TABLE employees
ADD email VARCHAR2(100);
```

This statement adds a new column to the table. Existing rows will have NULL in the new column unless a default or another applicable rule determines its value.

### 2.12.4 DROP and TRUNCATE

`DROP TABLE` removes the table definition and its data. `TRUNCATE TABLE` removes all rows while retaining the table structure. These operations are different from `DELETE`, which removes rows through DML and can use a `WHERE` clause.

Understanding the distinction is important because these commands have different effects on the database object and transaction behaviour.

### 2.12.5 Data Dictionary

Oracle maintains metadata about database objects in data dictionary views. These views provide information about tables, columns, constraints and other objects.

Views such as `USER_TABLES`, `USER_TAB_COLUMNS`, `USER_CONSTRAINTS` and `USER_OBJECTS` help a user inspect objects belonging to the current schema. The data dictionary is useful when verifying a database structure or investigating why a statement behaves in a particular way.

## 2.13 Constraints and Data Integrity

A database may be structurally correct but still contain invalid information. Constraints are rules applied to table columns or combinations of columns to prevent unacceptable data from being stored.

The main constraint types studied were:

### 2.13.1 NOT NULL

A `NOT NULL` constraint prevents a column from storing a NULL value. It is appropriate for information that must always be provided, such as a required identifier.

### 2.13.2 UNIQUE

A `UNIQUE` constraint ensures that duplicate values are not stored in the constrained column or column combination. It is useful for attributes that must be distinct but are not necessarily the primary key.

### 2.13.3 PRIMARY KEY

A primary key uniquely identifies each row in a table. It does not permit duplicate key values or NULL values. A table can have only one primary key constraint, although that key may consist of more than one column.

### 2.13.4 FOREIGN KEY

A foreign key establishes a relationship between tables. It ensures that a value in the referencing table corresponds to an existing key value in the referenced table, subject to the applicable NULL rules.

For example, an employee's department identifier can reference the department identifier in the `DEPARTMENTS` table. This prevents an employee from being assigned to a department that does not exist.

### 2.13.5 CHECK

A `CHECK` constraint validates a condition for values inserted or updated in a row.

```sql
CHECK (salary > 0)
```

This example ensures that the salary value satisfies the specified condition.

### 2.13.6 Managing Constraints

Constraints can be defined when a table is created or added later through `ALTER TABLE`. They can also be enabled, disabled or dropped. Oracle's data dictionary views can be used to inspect constraint names, types and associated columns.

The practical significance of constraints is that data integrity is enforced by the database itself. Instead of relying entirely on every application screen to validate information, the database provides a central layer of protection.

## 2.14 Views, Sequences, Indexes and Synonyms

Tables are not the only objects used in an Oracle database. Other database objects provide useful ways of presenting, generating or accessing information.

### 2.14.1 Views

A view is a stored query that is presented as a virtual table. It generally stores the query definition rather than a separate copy of the underlying data.

```sql
CREATE VIEW employee_department_view AS
SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM employees e
JOIN departments d
  ON e.department_id = d.department_id;
```

A user can query the view in a manner similar to querying a table. Views can simplify complex queries, provide a consistent representation of information and restrict which columns or rows are exposed to users.

Not every view can be modified through DML. The ability to insert, update or delete through a view depends on its structure and the rules governing the underlying tables.

### 2.14.2 Sequences

A sequence is a database object that generates numeric values. It is commonly used to produce identifiers for new records.

Oracle provides the pseudocolumns `NEXTVAL` and `CURRVAL` to retrieve sequence values. `NEXTVAL` advances the sequence and returns the next value, while `CURRVAL` returns the current value for the session after `NEXTVAL` has been referenced.

Sequences are useful when an application needs to generate unique identifiers without manually calculating the next available number.

### 2.14.3 Indexes

An index is a database object that can improve the efficiency of data retrieval. It provides an access structure that helps Oracle locate rows without necessarily scanning every row in a table.

Indexes are particularly useful on columns that are frequently used in search conditions or join conditions. However, they also require storage and must be maintained when the underlying data changes. Creating an index on every column is therefore not automatically beneficial.

The decision to create an index should consider query patterns, table size, update frequency and the cost of maintaining the index.

### 2.14.4 Synonyms

A synonym provides an alternative name for a database object. It can simplify references to objects and hide some details of their ownership or location. Synonyms do not create a duplicate copy of the object; they provide another name through which it can be referenced.

## 2.15 PL/SQL – Procedural Extension of SQL

SQL is effective for describing what data must be retrieved or modified. However, application logic often requires more than a single SQL statement. It may involve variables, decisions, repetition, exception handling and a sequence of related operations.

PL/SQL is Oracle's procedural extension to SQL. It allows SQL statements to be combined with procedural programming constructs and executed as a block.

### 2.15.1 Structure of a PL/SQL Block

A basic PL/SQL block has three sections:

```sql
DECLARE
    -- Variable and cursor declarations
BEGIN
    -- Executable statements
EXCEPTION
    -- Exception-handling statements
END;
/
```

The `DECLARE` section is optional and is used to declare variables, constants, cursors and other items. The `BEGIN` and `END` keywords enclose the executable section. The `EXCEPTION` section is optional and handles runtime errors.

The slash on a separate line is commonly used by Oracle command-line tools and script environments to submit the completed PL/SQL block. The exact execution behaviour depends on the client tool.

### 2.15.2 Variables and Data Types

Variables store values that can be used while a PL/SQL block is executing. They must be declared before they are used.

PL/SQL supports scalar data types such as `NUMBER`, `VARCHAR2`, `DATE` and `BOOLEAN`, along with composite and reference types.

The `%TYPE` attribute allows a variable to use the data type of an existing table column or another variable. This reduces the need to repeat a data type definition and helps keep declarations aligned with the database structure.

The `%ROWTYPE` attribute declares a record that can hold an entire row from a table or cursor. It is useful when several columns from the same record need to be processed together.

### 2.15.3 Assignments and SQL Statements in PL/SQL

PL/SQL uses the assignment operator `:=` to assign a value to a variable. SQL statements such as `SELECT`, `INSERT`, `UPDATE` and `DELETE` can also be included inside a PL/SQL block.

A `SELECT ... INTO` statement retrieves a value from the database and stores it in a PL/SQL variable. A single-row result is expected when using this form. If no row is returned or more than one row is returned, Oracle raises an exception.

### 2.15.4 Conditional Statements

Conditional statements allow a program to choose which instructions should execute.

The `IF`, `THEN`, `ELSIF` and `ELSE` constructs are used to implement conditional logic. They make it possible to perform different operations depending on values retrieved from the database or entered by a user.

### 2.15.5 Iterative Statements

Loops are used when a group of instructions must be repeated. PL/SQL provides basic loop structures, `WHILE` loops and `FOR` loops.

A basic loop continues until an explicit exit condition is reached. A `WHILE` loop repeats while its condition remains true. A numeric `FOR` loop automatically iterates over a specified range.

Loops are useful for procedural operations, although set-based SQL should generally be preferred when a single SQL statement can perform the required operation more efficiently.

### 2.15.6 Cursors

A cursor provides a way to process the rows returned by a SQL query. Cursors are particularly relevant when a PL/SQL program needs to examine records one at a time.

An implicit cursor is managed automatically by Oracle for SQL statements. An explicit cursor is declared by the programmer when more control over multi-row processing is required.

The typical explicit cursor workflow consists of declaring the cursor, opening it, fetching rows and closing it. Cursor attributes such as `%FOUND`, `%NOTFOUND`, `%ROWCOUNT` and `%ISOPEN` provide information about cursor execution.

The `%ROWTYPE` attribute can be used with a cursor to store a fetched row in a record. This makes it easier to work with multiple selected columns without declaring a separate variable for every field.

### 2.15.7 Exception Handling

An exception represents an error or unusual condition that occurs during program execution. PL/SQL provides an exception-handling section so that a program can respond to such conditions in a controlled manner.

Predefined exceptions include conditions such as `NO_DATA_FOUND` and `TOO_MANY_ROWS`. A programmer can also declare and raise user-defined exceptions where the application requires specific validation behaviour.

Exception handling does not mean that errors should simply be hidden. It should provide an appropriate response and preserve the correctness of the operation.

### 2.15.8 Procedures, Functions and Reusable Program Units

PL/SQL supports named program units. A procedure performs an operation and may return information through parameters. A function returns a value and can be used in contexts where a function result is expected.

Parameters allow information to be passed into and out of program units. Common parameter modes include `IN`, `OUT` and `IN OUT`.

Organising logic into procedures and functions improves reuse and makes larger database programs easier to maintain. Instead of repeating the same logic in multiple places, an application can call a common program unit.

## 2.16 Introduction to Oracle Forms 6i

After studying database structures and SQL operations, the training was extended to Oracle Forms 6i. Oracle Forms is a development tool used to build forms-based applications that interact with an Oracle database.

A database table is not necessarily a convenient interface for an ordinary user. Users generally need a screen through which they can enter, search, modify and save records without writing SQL statements themselves. A form provides this interaction layer.

Oracle Forms 6i supports data-entry screens and application logic associated with user actions. A form can be connected to database tables or views and can provide controls for entering and navigating records.

### 2.16.1 Forms and Database Interaction

A form acts as an interface between the user and the database. When a user enters or modifies information, the application can validate the input and perform the relevant database operation.

The database remains responsible for enforcing constraints and maintaining the stored records. Application-level validation improves usability, but it should not replace database constraints. A user may access the same database through more than one application, so important integrity rules should be enforced centrally.

### 2.16.2 Supply-Chain Data-Entry Context

The application context introduced during this stage was related to supply-chain data entry. A supply-chain workflow may involve information about materials, suppliers, orders, stock movement and related operational records.

The important learning point was the relationship between the database design and the interface used to maintain it. A data-entry form must correspond to a meaningful data structure. Fields shown to the user should map to appropriate database columns, and the order of operations should respect relationships and constraints.

The introduction to Forms 6i helped connect the SQL concepts with a practical application scenario. It demonstrated why database knowledge is required even when the end user interacts with a graphical screen rather than writing SQL directly.

---

# CHAPTER 3 – RESULTS, DISCUSSION AND TECHNICAL OBSERVATIONS

## 3.1 Overview of Learning Outcomes

The training provided a progression from basic database concepts to the use of Oracle technologies in a database-oriented application context. The initial topics established how information is represented in relational tables. SQL then provided the means to retrieve and modify that information. DDL and constraints explained how the structure and integrity of the database are maintained.

The later topics introduced transaction management, database objects and procedural programming. Finally, Oracle Forms 6i provided an application-level perspective in which users interact with database records through data-entry screens.

The main outcome was a clearer understanding of how these components are related. SQL is not an isolated query language; it is part of a larger database environment in which schema design, data integrity, transactions and application logic work together.

## 3.2 Understanding the Relationship Between Tables

One important observation was that information in a relational database is distributed across tables for a reason. A database should not be designed by simply placing every available field into one large table. Related entities should be represented in a structured manner, and relationships should be established through keys.

This arrangement makes joins necessary. A join is not merely a way to combine two query results; it is the mechanism through which related information stored in separate tables can be retrieved together.

The same principle is relevant to supply-chain applications. Supplier details, material details and transaction records may be maintained separately because they represent different entities. Their identifiers establish the relationships required to prepare meaningful reports.

## 3.3 Importance of Data Integrity

Constraints demonstrated that the correctness of a database cannot depend entirely on the person entering information. A form may validate that a field is not empty, but another application or a direct SQL statement may attempt to insert the same information.

Database constraints provide a central mechanism for enforcing important rules. Primary keys prevent duplicate identifiers, foreign keys preserve relationships and check constraints restrict values to acceptable conditions.

This separation of responsibility is important in multi-user environments. The application can provide convenient validation, while the database remains the final authority for rules that must always be followed.

## 3.4 Importance of Transaction Control

Transaction management provided an understanding of how multiple SQL operations can be treated as one logical unit. This is particularly important in business applications where an operation may involve more than one table.

The use of `COMMIT` and `ROLLBACK` helps control when changes become permanent. The concept of a savepoint provides additional control when only part of a transaction needs to be reversed.

The training material's discussion of read consistency and locking also highlighted that a database must operate correctly when multiple users access and modify information concurrently.

## 3.5 SQL and PL/SQL Serve Different Purposes

SQL and PL/SQL are related, but they are not interchangeable. SQL is declarative: the programmer specifies the data required or the operation to be performed. PL/SQL adds procedural constructs that allow a sequence of operations to be organised into a program.

For example, a single `UPDATE` statement may be sufficient to modify a group of records. A PL/SQL block becomes useful when the operation requires additional decisions, repeated processing, exception handling or coordination between several statements.

Understanding when to use a set-based SQL statement and when procedural logic is required is an important part of writing efficient database programs.

## 3.6 Database Objects and Application Design

Views, sequences and indexes serve different purposes. A view provides a reusable representation of a query. A sequence generates numeric values, often for identifiers. An index provides an access structure that may improve retrieval performance.

These objects should be selected according to the requirements of the application. For example, an index may improve a frequently executed search, but it also introduces storage and maintenance overhead. Similarly, a view may simplify access to related information, but its definition should be designed carefully, particularly when users need to modify data through it.

The training helped establish that database design involves decisions about both correctness and maintainability.

## 3.7 Connecting the Database to a User Interface

The introduction to Oracle Forms 6i showed how database operations are exposed to users through an application interface. A user should not need to understand the internal SQL statement used to save a record. The form provides the fields and controls required to perform the task.

However, the interface and database cannot be designed independently. The form must reflect the underlying table structure and relationships. Validation should be consistent with database rules, and the application should handle unsuccessful operations in a meaningful way.

The supply-chain data-entry context made this relationship easier to understand because operational information is generally entered as part of a larger business process rather than as isolated database records.

## 3.8 Assessment and Learning Evaluation

The training included an assessment in which a score of **9.5 out of 10** was obtained. This provided an indication of the understanding developed during the training. The score should be considered alongside the practical learning activities rather than as the only measure of the training outcome.

## 3.9 Limitations and Further Learning

The training introduced a broad set of Oracle database concepts, but the Oracle platform contains many additional features that were beyond the scope of this learning period. Advanced query optimisation, execution plans, indexing strategies, database administration, security configuration and performance monitoring require further study and practical exposure.

Similarly, an introduction to PL/SQL and Oracle Forms 6i does not represent complete proficiency in enterprise application development. More extensive work would be required to understand application architecture, validation across multiple forms, exception logging, deployment and long-term maintenance.

A useful next step would be to develop a complete database application around a defined operational workflow. Such an exercise would bring together schema design, constraints, SQL queries, PL/SQL program units, transaction handling and a user interface. It would also provide a better opportunity to test the behaviour of the system with realistic records and multiple users.

---

# CHAPTER 4 – CONCLUSION

The industrial training provided an opportunity to study Oracle database technologies in a structured manner, beginning with relational database fundamentals and progressing towards SQL, PL/SQL and Oracle Forms 6i. It helped establish how information is organised into tables, how relationships are maintained and how SQL is used to retrieve and manipulate records.

The SQL portion developed an understanding of query construction, filtering, sorting, functions, joins, grouping and subqueries. The study of DDL, constraints and database objects explained how a database structure is created and maintained. Transaction control further demonstrated the importance of preserving consistency when multiple operations form part of a single task.

PL/SQL extended this understanding by introducing procedural logic within the database environment. Variables, conditions, loops, cursors and exception handling provide the foundation for writing programs that coordinate database operations. The introduction to Oracle Forms 6i then connected these concepts with the user-facing side of a database application, particularly in the context of supply-chain data entry.

The most important learning from the training was that a database application is a combination of several connected components. Correct query writing is important, but it must be supported by a suitable schema, valid relationships, integrity constraints, transaction management and an interface that allows users to work with the data reliably.

The training strengthened my understanding of database systems and provided a practical foundation for further study in database application development. It also made the relationship between theoretical database concepts and their use in an organisational environment clearer.

---

# REFERENCES

1. Oracle Corporation. *Introduction to Oracle9i: SQL, Student Guide – Volume 1*. Production 1.0, June 2001.
2. Oracle Corporation. *Oracle Database 10g Documentation*. Oracle documentation resources. https://docs.oracle.com/
3. Oracle Corporation. *Oracle SQL Developer Documentation*. Oracle documentation resources. https://docs.oracle.com/en/database/
4. Oracle Corporation. *PL/SQL Language Reference*. Oracle documentation resources. https://docs.oracle.com/en/database/

*Note: The Oracle9i Student Guide was used as the supplied reference for core SQL concepts. The training environment used Oracle Database 10g and Oracle SQL Developer. References to product features should be checked against the documentation for the corresponding version when preparing the final institutional submission.*
