# Day 12 — 07 July 2026

## GROUP BY and HAVING

We learnt how to divide records into groups using GROUP BY. Instead of calculating one total for an entire table, we could group the records by a particular column and calculate a separate result for each group.

For example, grouping employees by department and applying AVG to salary gives the average salary for each department. We also practised grouping by more than one column. One important rule was that every selected column that is not inside a group function must appear in the GROUP BY clause.

We then studied HAVING, which filters groups after aggregation. This is different from WHERE, which filters individual rows before grouping. Understanding this distinction made aggregate queries much easier to reason about.
