-- ========================================================
-- FILE 03: AGGREGATIONS & CASTING
-- ========================================================

-- Scenario: Counting Unencrypted Users by Plan
-- Support Context: Management wants to know the scale of the SSL issue. I need to count how many unencrypted databases exist per plan tier.
SELECT plan_tier, COUNT(*) AS unencrypted_count
FROM user_databases
WHERE ssl_enabled = 'FALSE'
GROUP BY plan_tier;
-- Technical: Uses COUNT(*) and GROUP BY to aggregate data.
-- Plain English: "Group the users by plan type, and tell me how many unencrypted databases are in each group."


-- Scenario: Filtering Logs by a Number Stored as Text
-- Support Context: A customer asks "Did I ever set my billing limit over $100?" The limit is stored as text in the audit logs, so I need to cast it to a number to compare it.
SELECT log_id, raw_billing_limit, raw_user_id
FROM system_audit_logs
WHERE raw_billing_limit::NUMERIC > 100.00;
-- Technical: Uses the ::NUMERIC cast operator to temporarily convert text to a decimal number.
-- Plain English: "Look at the billing limit text in the logs, pretend it's a real number, and only show me where it is greater than 100."
