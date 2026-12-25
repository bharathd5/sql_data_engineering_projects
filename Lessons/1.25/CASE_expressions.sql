-- Think of CASE as an IF-THEN-ELSE decision maker for your data.
-- It checks each row one by one, tests your rules from top to bottom,
-- and hands back a specific label or value the moment it finds a match.


--Example: Bucket salaries
-- < 25 = 'Low'
-- 25-50 = 'Medium'
-- > 50 = 'High'

SELECT job_title_short, 
       salary_hour_avg,
       CASE
            WHEN salary_hour_avg < 25 THEN 'Low'
            WHEN salary_hour_avg < 50 THEN 'Medium'
            ELSE 'High'
        END AS salary_category
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL
LIMIT 10;

-- Handling Missing Data (Nulls)
-- Filter NULL salary values

SELECT job_title_short, 
       salary_hour_avg,
       CASE
            WHEN salary_hour_avg IS NULL THEN 'Misiing'
            WHEN salary_hour_avg < 25 THEN 'Low'
            WHEN salary_hour_avg < 50 THEN 'Medium'
            ELSE 'High'
        END AS salary_category
FROM job_postings_fact
LIMIT 10;


-- Categorizing categorical values
-- classify the 'job_title' column values as:

--     'Data Analyst'
--     'Data Enginner'
--     'Data Scientist'

SELECT job_title, job_title_short
FROM job_postings_fact
ORDER BY RANDOM()
LIMIT 20;
