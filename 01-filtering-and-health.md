# 01. Basic Filtering & System Health

These queries focus on finding specific records using `WHERE`, `AND`, `OR`, and sorting results to investigate system health.

## Scenario: Finding Active Projects in Specific Regions
**The Support Context:** A customer reports an API issue. I need to quickly see if there are other active projects in their region to determine if this is a localized outage.

SELECT region, org_name
FROM cluster_projects
WHERE region = 'us-east-1' OR region = 'eu-west-1'
ORDER BY org_name;
Technical: Uses the OR operator to filter for two specific regions and ORDER BY to sort alphabetically.
Plain English: "Show me all projects that are either on the East Coast or in Europe, and sort them by the company name.

**Scenario: Checking for Connection Overload**
**The Support Context:** A customer complains their app is slow. I want to see if any active projects are maxing out their connection limits (over 100).

SELECT project_id, active_connections
FROM cluster_projects
WHERE status = 'active' AND active_connections > 100
ORDER BY active_connections DESC;
