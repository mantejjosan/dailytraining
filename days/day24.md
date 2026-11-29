# Day 18 — 15 July 2026

## Views, Sequences and Database Objects

We continued learning about database objects beyond ordinary tables. A view is a stored query that can be used like a virtual table. It can simplify repeated queries and present users with only the information they need.

We also discussed sequences, which generate numeric values and are commonly used when unique identifiers are required. NEXTVAL obtains the next sequence value, while CURRVAL refers to the current value in the session after NEXTVAL has been used.

We briefly covered indexes and their purpose in helping Oracle locate rows more efficiently. We also discussed that indexes are not free: they occupy storage and can add work when data is inserted, updated or deleted. These topics helped connect SQL commands to the management of a real database.
