-- ========================================================
-- FILE 04: QUERY PERFORMANCE & INDEX SCANNING
-- ========================================================

-- Scenario: The billing dashboard is taking forever to load unpaid invoices. I need to check if the database is scanning the whole table (Seq Scan) instead of using an index.
EXPLAIN ANALYZE SELECT * FROM billing_invoices WHERE payment_status = 'unpaid';
-- Technical: EXPLAIN ANALYZE runs the query and shows the execution plan. If it says 'Seq Scan', it means it read every row.
-- Plain English: "Show me the step-by-step breakdown of how the database found these unpaid invoices."


-- Scenario: The DBA recommends adding an index to speed up the dashboard. 
CREATE INDEX idx_billing_invoices_status ON billing_invoices(payment_status);

-- Scenario: Because my mock table only has 4 rows, Postgres ignores the index and still does a Seq Scan (because reading 4 rows is faster). To prove the index works, I disable Seq Scans temporarily.
SET enable_seqscan = OFF;
EXPLAIN ANALYZE SELECT * FROM billing_invoices WHERE payment_status = 'unpaid';
-- Technical: Setting enable_seqscan = OFF forces the query planner to use the new index.
-- Plain English: "Force the database to use the new index so we can see how much faster it is."
