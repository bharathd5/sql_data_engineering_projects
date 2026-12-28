SELECT UNNEST([1,1,1,2])
UNION --Removes duplicactes
SELECT UNNEST([1,1,3]);

SELECT UNNEST([1,1,1,2])
UNION ALL--Includes duplicactes
SELECT UNNEST([1,1,3]);

SELECT UNNEST([1,1,1,2])
INTERSECT --keeps only the common item from both lists
SELECT UNNEST([1,1,3]);

SELECT UNNEST([1,1,1,2])
INTERSECT ALL --keeps common item from both lists
SELECT UNNEST([1,1,3]);

SELECT UNNEST([1,1,1,2])
EXCEPT--keeps unique value from one list to other list,duplicates removed
SELECT UNNEST([1,1,3]);

SELECT UNNEST([1,1,1,2])
EXCEPT ALL --similar to EXCEPT and also removes duplicates one-for-one
SELECT UNNEST([1,1,3]);

--Final Example:

CREATE OR REPLACE TEMP TABLE jobs_2023 AS
SELECT * EXCLUDE (job_id,job_posted_date)
FROM job_postings_fact
WHERE EXTRACT(YEAR FROM job_posted_date) = 2023;

SELECT * FROM jobs_2023;


CREATE OR REPLACE TEMP TABLE jobs_2024 AS
SELECT * EXCLUDE (job_id,job_posted_date)
FROM job_postings_fact
WHERE EXTRACT(YEAR FROM job_posted_date) = 2024;

SELECT * FROM jobs_2024;


-- Which unique job postings appeared in either 2023 or 2024?

SELECT
    'jobs_2023' AS table_name,
    COUNT(*)
FROM jobs_2023
UNION
SELECT
    'jobs_2024' AS table_name,
    COUNT(*)
FROM jobs_2024;


SELECT * FROM jobs_2023
UNION
SELECT * FROM jobs_2024;


-- What job postings appeared across both years, counting duplicates?

SELECT * FROM jobs_2023
UNION ALL
SELECT * FROM jobs_2024;


-- Which job postings appeared in 2023 but not in 2024?

SELECT * FROM jobs_2023
EXCEPT
SELECT * FROM jobs_2024;

-- Which job postings from 2023 remain after subtracting matching 2024
--postings, one-for-one?

SELECT * FROM jobs_2023
EXCEPT ALL
SELECT * FROM jobs_2024;

-- Which job postings appeared both in 2023 and 2024?

SELECT * FROM jobs_2023
INTERSECT
SELECT * FROM jobs_2024;


-- Which job postings appeared in both years, preserving duplicate counts?

SELECT * FROM jobs_2023
INTERSECT ALL
SELECT * FROM jobs_2024;