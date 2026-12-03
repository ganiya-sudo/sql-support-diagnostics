# PostgreSQL Support Diagnostics

A practical log of my SQL learning journey, focused on the queries a Technical Support Engineer actually needs. 

Instead of abstract database theory, this repository contains real-world diagnostic scenarios: finding customer data across multiple tables, checking system health, and troubleshooting issues using explicit joins, data casting, and filtering.

## Diagnostic Files

*   [01-filtering-and-health.sql](01-filtering-and-health.sql) - Basic WHERE clauses, AND/OR logic, and system health checks.
*   [02-relational_joins.sql](02-relational_joins.sql) - Using INNER JOIN and LEFT JOIN to connect customer data.
*   [03-aggregations_and_casting.sql](03-aggregations_and_casting.sql) - Using GROUP BY, COUNT, and casting messy text logs into numbers.
*   [04_performance_tuning.sql](04_performance_tuning.sql) - Using EXPLAIN ANALYZE and indexes to troubleshoot slow dashboard queries.
*   [schemas.sql](schemas.sql) - The mock database structure and data used for these tests.
