# HR Workforce Analytics (SQL)

Analysing a 200-employee company's headcount, pay, attrition
and performance using PostgreSQL.

## Objective
Answer the HR Head's questions: who works here, what do we pay
them, who is leaving, and are we paying fairly?

## Tools
PostgreSQL, pgAdmin, GitHub

## Dataset
Synthetic data in 3 tables:

| Table | Rows | Description |
|---|---|---|
| departments | 6 | Department name and location |
| employees | 200 | Personal, job, salary and status details |
| performance_reviews | about 400+ | Yearly ratings (1 to 5) for 2022 to 2024 |

## Project stages

| Stage | Focus | Status |
|---|---|---|
| 1. Explore | Understand the data's shape | Done |
| 2. Filter | WHERE and ORDER BY | Planned |
| 3. Summarise | GROUP BY and aggregates | Planned |
| 4. Combine | JOINs across tables | Planned |
| 5. Insights | CASE, subqueries, recommendations | Planned |

## Business questions answered so far
- Stage 1: What does the workforce data look like?
  (headcount, job levels, cities, salary range, data quality)

## Key findings
See [insights.md](insights.md).

## How to run
1. Create a PostgreSQL database
2. Run `data/setup.sql`
3. Run the files in `queries/` in order
