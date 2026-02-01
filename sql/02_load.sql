-- (The data is imported > right-click on raw table!) 
-- Data Overview
select * from raw;



-- Table 1. Employees
insert into employees(
	EmployeeNumber,
	Age,
	Gender,
	MaritalStatus,
	Education,
	EducationField,
	DistanceFromHome,
	NumCompaniesWorked,
	Over18
)
select
	EmployeeNumber::INT,
	Age::INT,
	Gender::gender,
	MaritalStatus::marital_status,
	Education::INT,
	EducationField::edu_field,
	DistanceFromHome::INT,
	NumCompaniesWorked::INT,
	Over18::CHAR(1)
from raw;

select * from employees;



-- Table 2. Job Details
insert into job_details(
	EmployeeNumber,
	Department,
	JobRole,
	JobLevel,
	BusinessTravel,
	StandardHours,
	OverTime
)
select
  EmployeeNumber,
  Department::VARCHAR(30),
  JobRole::VARCHAR(30),
  JobLevel,
  BusinessTravel::bus_travel,
  StandardHours,
  OverTime::yes_no
from raw;

select * from job_details;



-- Table 3. Compensation
insert into compensation(
	EmployeeNumber,
	MonthlyIncome,
	MonthlyRate,
	DailyRate,
	HourlyRate,
	PercentSalaryHike,
	StockOptionLevel
)
select 
	EmployeeNumber,
	MonthlyIncome,
	MonthlyRate,
	DailyRate,
	HourlyRate,
	PercentSalaryHike,
	StockOptionLevel
from raw;

select * from compensation;



-- Table 4. Satisfaction
insert into satisfaction(
	EmployeeNumber,
	JobInvolvement,
	JobSatisfaction,
	RelationshipSatisfaction,
	EnvironmentSatisfaction,
	WorkLifeBalance
)
select
	EmployeeNumber,
	JobInvolvement,
	JobSatisfaction,
	RelationshipSatisfaction,
	EnvironmentSatisfaction,
	WorkLifeBalance
from raw;

select * from satisfaction;



-- Table 5. Performance
insert into performance(
	EmployeeNumber,
	TrainingTimesLastYear,
	PerformanceRating
)
select
	EmployeeNumber,
	TrainingTimesLastYear,
	PerformanceRating
from raw;

select * from performance;



-- Table 6. Attrition Status
insert into attrition_status(
	EmployeeNumber,
	Attrition
)
select
	EmployeeNumber,
	Attrition::yes_no
from raw;

select * from attrition_status;



-- Table 7. Tenure
insert into tenure(
	EmployeeNumber,
	TotalWorkingYears,
	YearsAtCompany,
	YearsInCurrentRole,
	YearsSinceLastPromotion,
	YearsWithCurrManager
)
select 
	EmployeeNumber,
	TotalWorkingYears,
	YearsAtCompany,
	YearsInCurrentRole,
	YearsSinceLastPromotion,
	YearsWithCurrManager
from raw;

select * from tenure;