-- Odd: Below College has Education Field
select educationfield, count(*) 
from employees
where education = 1
group by educationfield;



drop view demographic_metrics;
-- Demographic Metrics
create view demographic_metrics as
select 
	employees.employeenumber, 
	age, 
	gender, 
	maritalstatus, 
	case
		when education = 1 THEN 'Below College'
        WHEN education = 2 THEN 'College'
        WHEN education = 3 THEN 'Bachelor'
        WHEN education = 4 THEN 'Master'
        WHEN education = 5 THEN 'Doctor'
	end as educationlevel, 
	attrition 
from employees
join attrition_status on employees.employeenumber = attrition_status.employeenumber;



drop view age_group_attrition_rate;
-- Age Group Attrition Rate
create view age_group_attrition_rate as
select 
	case
		when age < 30 then '<30'
		when age between 30 and 39 then '30-39'
		when age between 40 and 49 then '40-49'
		else '50+'
	end as age_group,
	count(*) filter (where attrition = 'Yes') as attrition_count,
	count(*) as total_employees,
	(count(*) filter (where attrition = 'Yes')::float / count(*)) * 100 as attrition_rate
from demographic_metrics
group by age_group
order by age_group;



drop view edulevel_attrition_rate;
-- Education Level Attrition Rate
create view edulevel_attrition_rate as
select 
	educationlevel,
	count(*) filter (where attrition = 'Yes') as attrition_count,
	count(*) as total_employees,
	(count(*) filter (where attrition = 'Yes')::float / count(*)) * 100 as attrition_rate
from demographic_metrics
group by educationlevel;



drop view gender_attrition_rate;
-- Gender Attrition Rate
create view gender_attrition_rate as
select 
	gender,
	count(*) filter (where attrition = 'Yes') as attrition_count,
	count(*) as total_employees,
	(count(*) filter (where attrition = 'Yes')::float / count(*)) * 100 as attrition_rate
from demographic_metrics
group by gender;



drop view maritalstatus_attrition_rate;
-- Marital Status Attrition Rate
create view maritalstatus_attrition_rate as
select 
	maritalstatus,
	count(*) filter (where attrition = 'Yes') as attrition_count,
	count(*) as total_employees,
	(count(*) filter (where attrition = 'Yes')::float / count(*)) * 100 as attrition_rate
from demographic_metrics
group by maritalstatus;



drop view monthly_income_attrition_rate;
-- Monthly Income Attrition Rate
create view monthly_income_attrition_rate as
with income_quartiles as (
	select 
		percentile_cont(0.25) within group (order by monthlyincome) as q1,
		percentile_cont(0.50) within group (order by monthlyincome) as q2,
		percentile_cont(0.75) within group (order by monthlyincome) as q3
	from compensation
)
select 
	case
		when monthlyincome < q1 then 'Low Pay'
		when monthlyincome >= q1 and monthlyincome < q2 then 'Low-Mid Pay'
		when monthlyincome >= q2 and monthlyincome < q3 then 'Mid-High Pay'
		else 'High Pay'
	end as monthlyincome_group,
	count(*) filter (where attrition = 'Yes') as attrition_count,
	count(*) as total_employees,
	(count(*) filter (where attrition = 'Yes')::float / count(*)) * 100 as attrition_rate
from compensation
join attrition_status on compensation.employeenumber = attrition_status.employeenumber
cross join income_quartiles
group by monthlyincome_group;

select distinct percentsalaryhike from compensation order by percentsalaryhike;

select avg(percentsalaryhike) from compensation;



drop view salary_hike_attrition_rate;
-- Percent Salary Hike Attrition Rate
create view salary_hike_attrition_rate as
select 
	case
		when percentsalaryhike < 15 then 'Low'
		when percentsalaryhike between 15 and 20 then 'Mid'
		else 'High'
	end as salary_hike_group,
	count(*) filter (where attrition = 'Yes') as attrition_count,
	count(*) as total_employees,
	(count(*) filter (where attrition = 'Yes')::float / count(*)) * 100 as attrition_rate
from compensation
join attrition_status 
	on compensation.employeenumber = attrition_status.employeenumber
group by salary_hike_group;



drop view job_satisfy_attrition_rate;
-- Job Satisfaction Attrition Rate
create view job_satisfy_attrition_rate as
select 
	case
		when jobsatisfaction = 1 then 'Low'
		when jobsatisfaction = 2 then 'Medium'
		when jobsatisfaction = 3 then 'High'
		when jobsatisfaction = 4 then 'Very High'
	end as job_satisfy_group,
	count(*) filter (where attrition = 'Yes') as attrition_count,
	count(*) as total_employees,
	(count(*) filter (where attrition = 'Yes')::float / count(*)) * 100 as attrition_rate
from satisfaction
join attrition_status 
	on satisfaction.employeenumber = attrition_status.employeenumber
group by job_satisfy_group;