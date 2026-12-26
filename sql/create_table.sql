-- Create the projects table
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_title TEXT,
    status TEXT,
    category TEXT,
    requested_by TEXT,
    po_number TEXT,
    budget REAL,
    actual_cost REAL,
    gp_pct REAL,
    pct_complete REAL,
    revenue_recognised REAL,
    revenue_active REAL,
    planned_start TEXT,
    planned_end TEXT,
    actual_start TEXT,
    actual_end TEXT,
    schedule_variance_days INTEGER
);

-- After importing project_portfolio.csv, convert empty cells to NULL
UPDATE projects SET actual_end = NULL WHERE actual_end = '';
UPDATE projects SET schedule_variance_days = NULL WHERE schedule_variance_days = '';