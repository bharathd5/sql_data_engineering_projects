select job_id,
       job_title_short,
       salary_year_avg,
       company_id
from job_postings_fact
limit 10;


select company_id, name
from company_dim
limit 10;

select * from job_postings_fact
limit 5;


select *
from skills_job_dim
limit 5;

select *
from skills_dim
limit 5;

select table_name,column_name,data_type
from information_schema.columns
where table_catalog='data_jobs';


select *
from information_schema.table_constraints
where table_catalog='data_jobs';

pragma show_tables;

pragma show_tables_expanded;


describe job_postings_fact;

describe company_dim;

describe skills_dim;

describe skills_job_dim;

show schemas;

show databases;

EXPORT DATABASE 'exported_schema' (FORMAT PARQUET);
