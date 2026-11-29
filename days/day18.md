# Day 14 — 09 July 2026

## Multiple-Row Subqueries and Set Operators

We continued subqueries with cases where the inner query returns more than one row. Operators such as IN, ANY and ALL help compare a value against a set of returned values. We also discussed how NULL values inside subqueries can affect comparisons, particularly when using NOT IN.

After that, we looked at set operators. UNION combines results and removes duplicate rows, while UNION ALL retains duplicates. INTERSECT returns rows common to both query results, and MINUS returns rows present in the first result but not the second.

We learnt that the queries being combined must have compatible numbers of columns and corresponding data types. These operators provide another way to combine information without writing a complicated join.
