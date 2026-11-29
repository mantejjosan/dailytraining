# Day 13 — 08 July 2026

## Subqueries

Today we started subqueries, which are queries placed inside another SQL statement. They are useful when the condition for an outer query depends on a value that must first be retrieved from the database.

We practised single-row subqueries, where the inner query returns one value. For example, we could retrieve employees whose salary is greater than the salary of a particular employee by first finding that employee's salary in an inner query.

We also discussed the order of execution at a conceptual level: the inner query supplies a result that the outer query then uses. The instructor reminded us to check whether a subquery returns one value or multiple values, because using the wrong comparison operator can produce an error.
