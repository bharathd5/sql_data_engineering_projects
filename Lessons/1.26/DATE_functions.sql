SELECT job_posted_date,
       job_posted_date::DATE AS date,
       job_posted_date::TIME AS time,
       job_posted_date::TIMESTAMP AS timestamp,
       job_posted_date::TIMESTAMPTZ AS timestampz
FROM job_postings_fact
LIMIT 10;


-- EXTRACT -> can be very useful when aggregation

SELECT 
    EXTRACT(YEAR FROM job_posted_date) AS job_posted_year,
    EXTRACT(MONTH FROM job_posted_date) AS job_posted_month,
    COUNT(job_id) AS job_count
FROM job_postings_fact
WHERE job_title_short = 'Data Engineer'
GROUP BY
    EXTRACT(YEAR FROM job_posted_date),
    EXTRACT(MONTH FROM job_posted_date)
ORDER BY
    job_posted_year,
    job_posted_month;

-- DATE_TRUNC 

SELECT 
    job_posted_date,
    DATE_TRUNC('month',job_posted_date) AS job_posted_month
FROM job_postings_fact
ORDER BY RANDOM()
LIMIT 10;