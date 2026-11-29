# Day 05 — 26 June 2026

## Conditions, Sorting and Aliases

We expanded our filtering practice with BETWEEN, IN, LIKE and NULL conditions. BETWEEN is useful for checking a range, IN checks whether a value belongs to a list, and LIKE is used for pattern matching. We also learnt that NULL represents a missing or unknown value and should be checked using `IS NULL` or `IS NOT NULL`, rather than using the equality operator.

We then used AND, OR and NOT to combine or reverse conditions. The ORDER BY clause helped us sort the resulting rows, while column aliases made the output easier to read.

A small but useful detail was that the order in which conditions are combined can change the result. Parentheses help make the intended logic clear.
