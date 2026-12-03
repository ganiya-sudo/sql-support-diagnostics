# PostgreSQL Support Diagnostics

A practical log of my SQL learning journey, focused on the queries a Technical Support Engineer actually needs. 

Instead of abstract database theory, this repository contains real-world diagnostic scenarios: finding customer data across multiple tables, checking system health, and troubleshooting issues using explicit joins, data casting, and filtering.

## Diagnostic Files

*   [00-schemas.sql](00-schemas.sql) - The mock database structure and data used for these tests. (Run this first!)
*   [01-filtering-and-health.sql](01-filtering-and-health.sql) - Basic WHERE clauses, AND/OR logic, and system health checks.
*   [02-relational-joins.sql](02-relational-joins.sql) - Using INNER JOIN and LEFT JOIN to connect customer data.
*   [03-aggregations-and-casting.sql](03-aggregations-and-casting.sql) - Using GROUP BY, COUNT, and casting messy text logs into numbers.
*   [04-performance-tuning.sql](04-performance-tuning.sql) - Using EXPLAIN ANALYZE and indexes to troubleshoot slow dashboard queries.
