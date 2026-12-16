# Claims Review Quality Tracker (SQL, MySQL)

A small MySQL project that tracks daily claim-file reviews and errors per reviewer, based on the kind of review and audit work done in claims data operations. All data is fictional.

## Tables
| Table | Purpose |
| --- | --- |
| reviewers | reviewer_id (primary key), reviewer_name |
| daily_reviews | one row per reviewer per day: files_reviewed, errors_found, claim_type (reviewer_id is a foreign key) |

## Skills shown
SELECT, WHERE, ORDER BY, LIMIT, SUM, AVG, ROUND, GROUP BY, HAVING, INNER JOIN, error-rate calculation.

## How to run
1. Open MySQL Workbench and run `01_setup.sql` once.
2. Open `02_queries.sql` and run one query at a time.

## Questions answered
- How many files were reviewed in total, per day, per claim type and per reviewer?
- Which reviewer has the highest error rate, and who is above 6%?
- Which day had the most files?
