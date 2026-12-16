-- Run ONE query at a time (highlight it, then click the first lightning bolt)
USE review_tracker;

-- Q1. See all data
SELECT * FROM daily_reviews;
-- Q2. Total files reviewed
SELECT SUM(files_reviewed) AS total_files FROM daily_reviews;
-- Q3. Days when a reviewer did 45 or more files
SELECT work_date, reviewer_id, files_reviewed FROM daily_reviews WHERE files_reviewed >= 45 ORDER BY files_reviewed DESC;
-- Q4. Average files per reviewer per day
SELECT AVG(files_reviewed) AS avg_files_per_day FROM daily_reviews;
-- Q5. Total files and errors for each claim type
SELECT claim_type, SUM(files_reviewed) AS files, SUM(errors_found) AS errors FROM daily_reviews GROUP BY claim_type;
-- Q6. Total files per day
SELECT work_date, SUM(files_reviewed) AS files FROM daily_reviews GROUP BY work_date ORDER BY work_date;
-- Q7. Claim types with more than 185 files
SELECT claim_type, SUM(files_reviewed) AS files FROM daily_reviews GROUP BY claim_type HAVING SUM(files_reviewed) > 185;
-- Q8. Files and errors for each reviewer (JOIN to get the name)
SELECT r.reviewer_name, SUM(d.files_reviewed) AS files, SUM(d.errors_found) AS errors FROM daily_reviews d INNER JOIN reviewers r ON d.reviewer_id = r.reviewer_id GROUP BY r.reviewer_name;
-- Q9. Error rate % for each reviewer, highest first
SELECT r.reviewer_name, ROUND(SUM(d.errors_found) * 100.0 / SUM(d.files_reviewed), 2) AS error_rate_pct FROM daily_reviews d INNER JOIN reviewers r ON d.reviewer_id = r.reviewer_id GROUP BY r.reviewer_name ORDER BY error_rate_pct DESC;
-- Q10. Reviewers whose error rate is above 6%
SELECT r.reviewer_name, ROUND(SUM(d.errors_found) * 100.0 / SUM(d.files_reviewed), 2) AS error_rate_pct FROM daily_reviews d INNER JOIN reviewers r ON d.reviewer_id = r.reviewer_id GROUP BY r.reviewer_name HAVING SUM(d.errors_found) * 100.0 / SUM(d.files_reviewed) > 6;
-- Q11. Best day: the date with the most files
SELECT work_date, SUM(files_reviewed) AS files FROM daily_reviews GROUP BY work_date ORDER BY files DESC LIMIT 1;
-- Q12. Reviewer with the most files
SELECT r.reviewer_name, SUM(d.files_reviewed) AS files FROM daily_reviews d INNER JOIN reviewers r ON d.reviewer_id = r.reviewer_id GROUP BY r.reviewer_name ORDER BY files DESC LIMIT 1;
