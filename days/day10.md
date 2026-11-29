# Day 08 — 01 July 2026

## Conversion and NULL-Handling Functions

Today we studied how Oracle handles values of different data types. Sometimes Oracle performs implicit conversion automatically, but explicit conversion is generally safer because it makes the intended format clear.

We practised TO_CHAR, TO_NUMBER and TO_DATE. For example, TO_CHAR can format a date or number for display, while TO_DATE converts character data into a date value using a specified format model.

We also covered NULL-handling functions such as NVL, NVL2, NULLIF and COALESCE. These functions are useful when a column may contain NULL values. We discussed CASE and DECODE as ways to return different results depending on conditions. It was interesting to see how much formatting and conditional logic could be handled inside a query itself.
