/*
Question: What are the most optimal skills for data engineers—
balancing both demand and salary?
- Create a ranking column that combines demand count and median salary
 to identify the most valuable skills.
- Focus only on remote Data Engineer positions with specified 
annual salaries.
- Why?
    - This approach highlights skills that balance market demand and 
    financial reward. It weights core skills appropriately instead of letting rare, outlier skills distort the results.
    - The natural log transformation ensures that both 
    high-salary and widely in-demand skills surface as
the most practical and valuable to learn for data engineering careers.
*/
select sd.skills,
       round(median(jpf.salary_year_avg),1) as median_salary,
       count(jpf.*) as demand_count,
       round(ln(count(jpf.*)),1) as in_demand_count,
       round((ln(count(jpf.*)) * median(jpf.salary_year_avg))/1_000_000, 2) as optimal_score
from job_postings_fact as jpf
inner join skills_job_dim as sjd
on jpf.job_id = sjd.job_id
inner join skills_dim as sd
on sjd.skill_id = sd.skill_id
where jpf.job_title_short = 'Data Engineer'
and jpf.salary_year_avg is not NULL
and jpf.job_work_from_home = True
group by sd.skills
having count(sjd.job_id) > 10
order by optimal_score DESC
limit 25;