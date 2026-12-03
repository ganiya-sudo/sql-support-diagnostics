-- ========================================================
-- FILE 01: BASIC FILTERING & SYSTEM HEALTH
-- ========================================================

-- Scenario: Finding Active Projects in Specific Regions
-- Support Context: A customer reports an API issue. I need to quickly see if there are other active projects in their region to determine if this is a localized outage.
SELECT region, org_name
FROM cluster_projects
WHERE region = 'us-east-1' OR region = 'eu-west-1'
ORDER BY org_name;
-- Technical: Uses the OR operator to filter for two specific regions.
-- Plain English: "Show me all projects that are either on the East Coast or in Europe."


-- Scenario: Checking for Connection Overload
-- Support Context: A customer complains their app is slow. I want to see if any active projects are maxing out their connection limits (over 100).
SELECT project_id, active_connections
FROM cluster_projects
WHERE status = 'active' AND active_connections > 100
ORDER BY active_connections DESC;
-- Technical: Combines AND with a comparison operator (>) and sorts descending (DESC).
-- Plain English: "Show me active projects with more than 100 connections, highest numbers first."


-- Scenario: Finding Unencrypted Free Tier Databases
-- Support Context: Security audit time. I need to find any free-tier customers who have SSL disabled so the team can send them a warning email.
SELECT customer_email, plan_tier, ssl_enabled
FROM user_databases
WHERE plan_tier = 'free' AND ssl_enabled = 'FALSE';
-- Technical: Uses string matching to isolate a specific security vulnerability.
-- Plain English: "Find all free users who are not using SSL encryption."
