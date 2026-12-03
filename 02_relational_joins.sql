-- ========================================================
-- FILE 02: RELATIONAL JOINS
-- ========================================================

-- Scenario: Finding Failed Backups for Paid Users
-- Support Context: A Pro or Enterprise customer emails saying their data isn't backed up. I need to join the user database to the backup log to confirm the failure.
SELECT u.db_id, u.customer_email, u.plan_tier, b.last_backup_date
FROM user_databases u
JOIN database_backups b ON u.db_id = b.db_id
WHERE (u.plan_tier = 'pro' OR u.plan_tier = 'enterprise') AND b.backup_status = 'failed'
ORDER BY b.last_backup_date DESC;
-- Technical: An INNER JOIN linking user_databases and database_backups.
-- Plain English: "Match user accounts with backup logs. Only show Pro/Enterprise users whose backup status is 'failed'."


-- Scenario: The "Who Hasn't Paid?" Check
-- Support Context: I need to see all user accounts alongside their invoices. If a user hasn't generated an invoice yet, I still want to see their account.
SELECT u.db_id, u.customer_email, bi.invoice_id, bi.amount_due_usd 
FROM user_databases u
LEFT JOIN billing_invoices bi ON u.db_id = bi.db_id;
-- Technical: A LEFT JOIN keeps all records from the left table even if there is no matching record in the right table.
-- Plain English: "Show me everyone in the system. If they have an invoice, show it. If they don't, leave it blank."
