-- SQLite 3.25+; fictional portfolio demonstration.
-- Run from this directory using the sqlite3 CLI:
-- sqlite3 :memory: < kpi_queries.sql
.bail on
.mode csv
.import sample_requests.csv requests
.headers on
.mode column

WITH eligible AS (
  SELECT * FROM requests WHERE status NOT IN ('Duplicate','Cancelled')
), closed AS (
  SELECT *, julianday(closed_date)-julianday(received_date) AS cycle_days
  FROM eligible WHERE status='Closed'
), ranked AS (
  SELECT cycle_days, row_number() OVER (ORDER BY cycle_days) AS rn,
         count(*) OVER () AS n FROM closed
)
SELECT
  (SELECT round(100.0*sum(CASE WHEN closed_date<=original_due_date THEN 1 ELSE 0 END)/nullif(count(*),0),2) FROM closed) AS on_time_pct,
  (SELECT round(100.0*sum(CASE WHEN first_review_result='Pass' THEN 1 ELSE 0 END)/nullif(count(*),0),2) FROM eligible WHERE first_review_result IN ('Pass','Fail')) AS first_pass_pct,
  (SELECT count(*) FROM eligible WHERE status<>'Closed' AND original_due_date<'2026-10-17') AS overdue_open,
  (SELECT avg(cycle_days) FROM ranked WHERE rn IN ((n+1)/2,(n+2)/2)) AS median_cycle_days;

-- Exception queue: waiting for information does not pause the deadline.
SELECT request_id, owner, status, original_due_date
FROM requests
WHERE status NOT IN ('Closed','Duplicate','Cancelled')
  AND original_due_date<'2026-10-17'
ORDER BY original_due_date, request_id;

-- Validation: expect zero rows for the supplied sample.
SELECT request_id, 'duplicate ID' AS issue FROM requests
GROUP BY request_id HAVING count(*)>1
UNION ALL
SELECT request_id, 'invalid dates or closure state' FROM requests
WHERE julianday(received_date) IS NULL
   OR julianday(original_due_date) IS NULL
   OR original_due_date<received_date
   OR (status='Closed' AND (julianday(closed_date) IS NULL OR closed_date<received_date))
   OR (status<>'Closed' AND coalesce(closed_date,'')<>'');
