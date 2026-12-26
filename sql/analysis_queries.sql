-- Q1. Portfolio summary
SELECT COUNT(*) AS total_projects,
       ROUND(SUM(budget), 0) AS total_budget,
       ROUND(SUM(actual_cost), 0) AS total_cost,
       ROUND((SUM(budget) - SUM(actual_cost)) * 100.0 / SUM(budget), 1) AS gp_percent
FROM projects;

-- Q2. Projects by status
SELECT status, COUNT(*) AS projects
FROM projects
GROUP BY status;

-- Q3. Budget and margin by category
SELECT category, COUNT(*) AS projects,
       ROUND(SUM(budget), 0) AS total_budget,
       ROUND((SUM(budget) - SUM(actual_cost)) * 100.0 / SUM(budget), 1) AS gp_percent
FROM projects
GROUP BY category
ORDER BY gp_percent DESC;

-- Q4. PO utilisation
SELECT po_number,
       ROUND(SUM(budget), 0) AS po_budget,
       ROUND(SUM(revenue_recognised), 0) AS recognised,
       ROUND(SUM(revenue_active), 0) AS pending,
       ROUND(SUM(revenue_recognised) * 100.0 / SUM(budget), 1) AS pct_used
FROM projects
GROUP BY po_number;

-- Q5. Over-budget projects
SELECT project_title, category, status, budget, actual_cost,
       ROUND(actual_cost - budget, 2) AS overrun
FROM projects
WHERE actual_cost > budget
ORDER BY overrun DESC;

-- Q6. Stakeholder share of budget
SELECT requested_by, COUNT(*) AS projects,
       ROUND(SUM(budget) * 100.0 / (SELECT SUM(budget) FROM projects), 1) AS share_pct
FROM projects
GROUP BY requested_by
ORDER BY share_pct DESC;

-- Q7. On time vs late (completed projects)
SELECT CASE WHEN schedule_variance_days <= 0 THEN 'On time' ELSE 'Late' END AS delivery,
       COUNT(*) AS projects
FROM projects
WHERE status = 'Completed'
GROUP BY delivery;

-- Q8. Average delay by category
SELECT category,
       ROUND(AVG(schedule_variance_days), 1) AS avg_delay_days,
       MAX(schedule_variance_days) AS worst_delay_days
FROM projects
WHERE status = 'Completed'
GROUP BY category
ORDER BY avg_delay_days DESC;

-- Q9. Overdue active projects (as of 7 Dec 2026)
SELECT project_title, category, planned_end, pct_complete
FROM projects
WHERE status = 'Active' AND planned_end < '2026-12-07'
ORDER BY planned_end;

-- Q10. Projects completed per month
SELECT SUBSTR(actual_end, 1, 7) AS month, COUNT(*) AS completed
FROM projects
WHERE status = 'Completed'
GROUP BY month
ORDER BY month;