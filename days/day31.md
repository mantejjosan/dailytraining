# Day 23 — 22 July 2026

## Understanding the Data-Entry Workflow

We spent the day understanding the purpose of the proposed supply-chain data-entry form and relating it to the database concepts we had studied. Before building a screen, it was important to understand what information a user would need to enter and how that information would relate to the database.

We discussed the difference between a database table and a form. The table stores the records, whereas the form provides fields and controls through which a user can enter, view or modify those records. This separation makes data entry easier and can reduce mistakes compared with asking users to interact directly with SQL.

We also considered why validation matters in a supply-chain application. Required fields should not be left empty, identifiers should be valid and related records should refer to existing data. Some rules can be enforced through database constraints, while the form can guide the user before data is submitted.

This was a useful change from studying individual SQL statements to thinking about a complete data-entry workflow. The training had started with database fundamentals, but the project showed how those fundamentals support an actual business process.
