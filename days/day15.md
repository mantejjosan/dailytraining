# Day 11 — 06 July 2026

## Aggregate Functions

Today we moved from retrieving individual records to calculating summaries. We studied group functions such as AVG, SUM, MIN, MAX and COUNT. These functions operate on a set of rows and return a single summary value.

We practised calculating totals and averages and observed the difference between COUNT(*) and COUNT(column). COUNT(*) counts rows, while COUNT(column) ignores NULL values in that column. We also discussed DISTINCT, which prevents duplicate values from being counted or returned.

These functions seemed especially relevant to business databases. For example, a company could use them to calculate the total quantity supplied, the average order value or the number of entries recorded.
