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