# Project Portfolio Analysis – SQL & Power BI

https://github.com/user-attachments/assets/6e40c3e4-64ea-4de4-971e-067f188eb373

An end-to-end analysis of a digital marketing agency's project portfolio: 80 projects across 3 purchase orders (POs).
It tracks budget use, profitability, cost overruns and on-time delivery, using Excel, SQL and Power BI.

> **Note:** Data is anonymized to protect client confidentiality. Project names, stakeholders and PO numbers are placeholders, and dates are simulated. Portfolio snapshot as of 7 December 2026.

---

## Business Problem
The agency delivers emailers, websites, banners, videos, print assets and interactive visual aids (IVAs) for one client. Managers needed a single view to answer:
- How much of the portfolio's value has been delivered, and how much is still pending?
- Which types of work are most and least profitable?
- Which projects went over budget or are running late?
- Where do delays happen most often?

## Tools Used
| Tool | Used for |
|---|---|
| Excel | Data cleaning, anonymization, formulas (GP %, revenue recognised, schedule variance), Excel Table |
| SQL (SQLite) | 10 analysis queries using GROUP BY, CASE WHEN, WHERE, subqueries and date functions |
| Power BI | 4-page interactive dashboard with Power Query, DAX measures, slicers and conditional formatting |

## Process
1. **Excel:** cleaned and anonymized the project tracker, standardised statuses and dates, and added calculated columns.
2. **SQL:** loaded the data into a `projects` table and answered 10 business questions (see the `sql` folder).
3. **Power BI:** built DAX measures and designed 4 report pages: Executive Dashboard, Overview, Budget & Profitability, and Schedule Performance.

## Dashboard

### Executive Dashboard
![Executive Dashboard](images/page0_dashboard.png)

### Overview
![Overview](images/page1_overview.png)

### Budget & Profitability
![Budget & Profitability](images/page2_budget.png)

### Schedule Performance
![Schedule Performance](images/page3_schedule.png)

## SQL Analysis
![Margin by category](images/sql_category_margin.png)
![Over-budget projects](images/sql_over_budget.png)
![On time vs late](images/sql_on_time.png)

Sample query: gross margin by category
```sql
SELECT category, COUNT(*) AS projects,
       ROUND(SUM(budget), 0) AS total_budget,
       ROUND((SUM(budget) - SUM(actual_cost)) * 100.0 / SUM(budget), 1) AS gp_percent
FROM projects
GROUP BY category
ORDER BY gp_percent DESC;
```

## Key Insights
- **Portfolio size:** 80 projects (51 completed, 29 active) worth $549K, delivered at a cost of $253K, a **53.9% gross margin**.
- **Revenue:** $470K (86%) has been recognised, and **$79K is still pending** from active work.
- **Most profitable work:** Website projects earn the highest margin (**61.6%**). IVA (**44.6%**) and Banners (**45.5%**) earn the lowest.
- **Cost overruns:** **6 projects went over budget**, losing about **$5.9K** in total. The worst, Asset-060 (an emailer), cost 50% more than its budget. Two of the six are still active.
- **Delivery:** only **23 of 51** completed projects (**45%**) finished on time, with an average delay of **2.5 days**. Print assets ran the latest (4.5 days on average).
- **Risk:** **5 active projects are past their deadline**, and active work is **63% complete** on average.
- **Stakeholder dependency:** one stakeholder requested about **50%** of all work by value.

## Recommendations
1. Review pricing and effort estimates for IVA and Banner work, which earn the lowest margins.
2. Set a cost alert when a project reaches 90% of its budget, to catch overruns early.
3. Add buffer days to print and banner timelines, and track the reasons for delays.
4. Prioritise the 5 overdue active projects, starting with the least complete.

## Repository Structure
```
├── README.md
├── data/        Project Portfolio Data.xlsx, project_portfolio.csv
├── sql/         create_table.sql, analysis_queries.sql
├── powerbi/     Project_Portfolio_Dashboard.pbix, Project_Portfolio_Dashboard.pdf
└── images/      dashboard and SQL screenshots
```

## How to Explore
1. **Dashboard:** download `powerbi/Project_Portfolio_Dashboard.pbix` and open it in Power BI Desktop (free), or view `Project_Portfolio_Dashboard.pdf`.
2. **SQL:** in DB Browser for SQLite, create a new database, run `sql/create_table.sql`, import `data/project_portfolio.csv` into the `projects` table, then run `sql/analysis_queries.sql`.
