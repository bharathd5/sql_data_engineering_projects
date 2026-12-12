#LEFT JOIN-------
#Gets all the values from the left table 
#and only matching from the right table

select jpf.job_id,
       jpf.job_title_short,
       cd.company_id,
       cd.name as company_name,
       jpf.job_location
from job_postings_fact as jpf
left join company_dim as cd
on jpf.company_id = cd.company_id;


-----------------------------------------------------


#RIGHT JOIN
#This gets all the values from the right table and
#matching values from the left table

select jpf.job_id,
       jpf.job_title_short,
       cd.company_id,
       cd.name as company_name,
       jpf.job_location
from job_postings_fact as jpf
right join company_dim as cd
on jpf.company_id = cd.company_id;

-----------------------------------------------------


#INNER JOIN
#combines rows from two or more tables and
#returns only the records that have matching values in both tables

select jpf.job_id,
       jpf.job_title_short,
       cd.company_id,
       cd.name as company_name,
       jpf.job_location
from job_postings_fact as jpf
inner join company_dim as cd
on jpf.company_id = cd.company_id;

-----------------------------------------------------

#FULL OUTER JOIN
#Returns all rows from both the left and right tables. 
#When rows match based on the join condition, 
#their columns are combined into a single row; 
#when there is no match, the missing side is filled with NULL values


select jpf.job_id,
       jpf.job_title_short,
       cd.company_id,
       cd.name as company_name,
       jpf.job_location
from job_postings_fact as jpf
full outer join company_dim as cd
on jpf.company_id = cd.company_id;


-------------------------------------------

#EXAMPLE

select *
from skills_job_dim
limit 10;

select *
from skills_dim
limit 10;


select jpf.job_id,
       jpf.job_title_short,
       sjd.skill_id,
       sd.skills
from job_postings_fact as jpf
left join skills_job_dim as sjd
on jpf.job_id = sjd.job_id
left join skills_dim as sd
on sjd.skill_id = sd.skill_id;


-------------------------------------------------

select jpf.job_id,
       jpf.job_title_short,
       sjd.skill_id,
       sd.skills
from job_postings_fact as jpf
inner join skills_job_dim as sjd
on jpf.job_id = sjd.job_id
inner join skills_dim as sd
on sjd.skill_id = sd.skill_id;