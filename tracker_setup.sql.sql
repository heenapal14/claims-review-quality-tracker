-- Project 2: Claims Review Quality Tracker (fictional data)
DROP DATABASE IF EXISTS review_tracker;
CREATE DATABASE review_tracker;
USE review_tracker;

CREATE TABLE reviewers (reviewer_id INT PRIMARY KEY, reviewer_name VARCHAR(30));
CREATE TABLE daily_reviews (
  review_id INT PRIMARY KEY,
  work_date DATE,
  reviewer_id INT,
  claim_type VARCHAR(20),
  files_reviewed INT,
  errors_found INT,
  FOREIGN KEY (reviewer_id) REFERENCES reviewers(reviewer_id)
);

INSERT INTO reviewers VALUES
(1, 'Reviewer A'),
(2, 'Reviewer B'),
(3, 'Reviewer C'),
(4, 'Reviewer D');

INSERT INTO daily_reviews VALUES
(1, '2026-11-02', 1, 'Vehicle', 40, 1),
(2, '2026-11-02', 2, 'Medical', 42, 0),
(3, '2026-11-02', 3, 'Pharmacy', 32, 6),
(4, '2026-11-02', 4, 'Transport', 33, 2),
(5, '2026-11-03', 1, 'Medical', 48, 0),
(6, '2026-11-03', 2, 'Pharmacy', 46, 1),
(7, '2026-11-03', 3, 'Transport', 31, 2),
(8, '2026-11-03', 4, 'Vehicle', 43, 3),
(9, '2026-11-04', 1, 'Pharmacy', 32, 1),
(10, '2026-11-04', 2, 'Transport', 32, 4),
(11, '2026-11-04', 3, 'Vehicle', 43, 2),
(12, '2026-11-04', 4, 'Medical', 48, 0),
(13, '2026-11-05', 1, 'Transport', 37, 4),
(14, '2026-11-05', 2, 'Vehicle', 31, 4),
(15, '2026-11-05', 3, 'Medical', 48, 5),
(16, '2026-11-05', 4, 'Pharmacy', 31, 1),
(17, '2026-11-06', 1, 'Vehicle', 31, 4),
(18, '2026-11-06', 2, 'Medical', 34, 2),
(19, '2026-11-06', 3, 'Pharmacy', 43, 3),
(20, '2026-11-06', 4, 'Transport', 47, 0);

SELECT COUNT(*) AS reviewers FROM reviewers;
SELECT COUNT(*) AS review_rows FROM daily_reviews;
