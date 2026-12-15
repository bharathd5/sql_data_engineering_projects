-- .read Lessons/1.21/1.21_DDL_DML_part1.sql


drop database if exists jobs_mart;

#-- DDL commands
#--create database

create database if not exists jobs_mart;

show databases;


select *
from information_schema.schemata;


# --create Schema/drop schema

use jobs_mart;

create schema if not exists staging;

--drop schema staging;

create table if not exists staging.preferred_roles (
    role_id int primary key,
    role_name varchar
);

select *
from information_schema.tables
where table_catalog = 'jobs_mart';


# --Insert data into table

insert into staging.preferred_roles (role_id,role_name)
values
    (1, 'Data Engineer'),
    (2, 'Senior Data Engineer'),
    (3, 'Data Analyst');

select *
from staging.preferred_roles;

alter table staging.preferred_roles
add column preferred_role boolean;

update staging.preferred_roles
set preferred_role = TRUE
where role_id = 1 or role_id = 2;


update staging.preferred_roles
set preferred_role = FALSE
where role_id = 3;


#-- changing table name -- clolumn name and it's values
# -- setting priorty level from 1-less to 3-higher


alter table staging.preferred_roles
rename to priority_roles;

select *
from staging.priority_roles;

alter table staging.priority_roles
rename column preferred_role to priority_level;

alter table staging.priority_roles
alter column priority_level type int;

update staging.priority_roles
set priority_level = 3
where role_id = 3;



#--To delete rows -- we can use this
-- delete from staging.preferred_roles
-- where role_id=2 and role_name='Senior Data Engineer';