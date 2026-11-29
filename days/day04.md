# Day 04 — 25 June 2026

## Filtering Records with WHERE

Today we focused on restricting the records returned by a query. The WHERE clause allows us to specify a condition, so instead of displaying every row in a table, Oracle returns only the rows that satisfy the condition.

We practised comparison operators such as `=`, `>`, `<`, `>=` and `<=`. We also discussed how character values are written inside single quotation marks and why text comparisons need to be handled carefully.

For example, `SELECT * FROM employees WHERE salary > 3000;` retrieves employees whose salary is greater than 3000. Our instructor asked us to predict the result before executing queries, which helped us understand the conditions instead of simply memorising syntax.
