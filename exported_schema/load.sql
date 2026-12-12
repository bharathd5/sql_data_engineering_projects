COPY company_dim FROM 'exported_schema/company_dim.parquet' (FORMAT 'parquet');
COPY skills_dim FROM 'exported_schema/skills_dim.parquet' (FORMAT 'parquet');
COPY job_postings_fact FROM 'exported_schema/job_postings_fact.parquet' (FORMAT 'parquet');
COPY skills_job_dim FROM 'exported_schema/skills_job_dim.parquet' (FORMAT 'parquet');
