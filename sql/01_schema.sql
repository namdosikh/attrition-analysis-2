-- Create raw table to store the imported raw data from .csv
create table raw(
	Age							INT,
	Attrition					VARCHAR(3),
	BusinessTravel				VARCHAR(30),
	DailyRate					INT,
	Department					VARCHAR(50),
	DistanceFromHome			INT,
	Education					INT,
	EducationField				VARCHAR(20),
	EmployeeCount				INT,
	EmployeeNumber				INT,
	EnvironmentSatisfaction		INT,
	Gender						VARCHAR(10),
	HourlyRate					INT,
	JobInvolvement				INT,
	JobLevel					INT,
	JobRole						VARCHAR(50),
	JobSatisfaction				INT,
	MaritalStatus				VARCHAR(20),
	MonthlyIncome				INT,
	MonthlyRate					INT,
	NumCompaniesWorked			INT,
	Over18						CHAR(1),
	OverTime					VARCHAR(5),
	PercentSalaryHike			INT,
	PerformanceRating			INT,
	RelationshipSatisfaction	INT,
	StandardHours				INT,
	StockOptionLevel			INT,
	TotalWorkingYears			INT,
	TrainingTimesLastYear		INT,
	WorkLifeBalance				INT,
	YearsAtCompany				INT,
	YearsInCurrentRole			INT,
	YearsSinceLastPromotion		INT,
	YearsWithCurrManager		INT
);

select * from raw;



-- Table 1. Employees
select distinct gender from raw;
create type gender as enum ('Male', 'Female');
select distinct maritalstatus from raw;
create type marital_status as enum ('Married', 'Divorced', 'Single');
select distinct education from raw;
select distinct educationfield from raw;
create type edu_field as enum (
	'Marketing',
	'Human Resources',
	'Other',
	'Life Sciences',
	'Technical Degree',
	'Medical'
);
select distinct over18 from raw;

create table employees(
	EmployeeNumber		INT PRIMARY KEY,
	Age					INT,
	Gender				gender,
	MaritalStatus		marital_status,
	Education			INT,
	EducationField		edu_level,
	DistanceFromHome	INT,
	NumCompaniesWorked	INT,
	Over18				CHAR(1)
);

select * from employees;



-- Table 2. Job Details
select distinct department from raw;
select distinct jobrole from raw;
select distinct joblevel from raw;
select distinct businesstravel from raw;
CREATE TYPE bus_travel AS ENUM (
	'Non-Travel',
	'Travel_Rarely',
	'Travel_Frequently'
);
select distinct standardhours from raw;
select distinct overtime from raw;
create type yes_no as enum ('Yes', 'No');

create table job_details(
	job_id				SERIAL PRIMARY KEY,
	EmployeeNumber		INT,
	Department			VARCHAR(30),
	JobRole				VARCHAR(30),
	JobLevel			INT,
	BusinessTravel		bus_travel,
	StandardHours		INT,
	OverTime			yes_no,
	CONSTRAINT fk_job_employee FOREIGN KEY (EmployeeNumber) REFERENCES employees(EmployeeNumber)
);

select * from job_details;



-- Table 3. Compensation
select distinct monthlyincome from raw;
select distinct monthlyrate from raw;
select distinct dailyrate from raw;
select distinct hourlyrate from raw;
select distinct percentsalaryhike from raw;
select distinct stockoptionlevel from raw;

create table compensation(
	compensation_id		SERIAL PRIMARY KEY,
	EmployeeNumber		INT,
	MonthlyIncome		INT,
	MonthlyRate			INT,
	DailyRate			INT,
	HourlyRate			INT,
	PercentSalaryHike	INT,
	StockOptionLevel	INT,
	CONSTRAINT fk_compensation_employee FOREIGN KEY (EmployeeNumber) REFERENCES employees(EmployeeNumber)
);

select * from compensation;



-- Table 4. Satisfaction
select distinct JobInvolvement from raw;
select distinct JobSatisfaction from raw;
select distinct RelationshipSatisfaction from raw;
select distinct EnvironmentSatisfaction from raw;
select distinct WorkLifeBalance from raw;

create table satisfaction(
	satisfaction_id				SERIAL PRIMARY KEY,
	EmployeeNumber				INT,
	JobInvolvement				INT,
	JobSatisfaction				INT,
	RelationshipSatisfaction	INT,
	EnvironmentSatisfaction		INT,
	WorkLifeBalance				INT,
	CONSTRAINT fk_satisfaction_employee FOREIGN KEY (EmployeeNumber) REFERENCES employees(EmployeeNumber)
);

select * from satisfaction;



-- Table 5. Performance
select distinct TrainingTimesLastYear from raw;
select distinct PerformanceRating from raw;

create table performance(
	performance_id			SERIAL PRIMARY KEY,
	EmployeeNumber			INT,
	TrainingTimesLastYear	INT,
	PerformanceRating		INT,
	CONSTRAINT fk_performance_employee FOREIGN KEY (EmployeeNumber) REFERENCES employees(EmployeeNumber)
);

select * from performance;



-- Table 6. Employment Status
select distinct attrition from raw;
create table attrition_status(
	EmployeeNumber	INT PRIMARY KEY,
	Attrition		yes_no,
	CONSTRAINT fk_attrition_employee FOREIGN KEY (EmployeeNumber) REFERENCES employees(EmployeeNumber)	
);

select * from attrition_status;

-- Table 7. Tenure
create table tenure(
	tenure_id				SERIAL PRIMARY KEY,
	EmployeeNumber			INT,
	TotalWorkingYears		INT,
	YearsAtCompany			INT,
	YearsInCurrentRole		INT,
	YearsSinceLastPromotion	INT,
	YearsWithCurrManager	INT,
	CONSTRAINT fk_tenure_employee FOREIGN KEY (EmployeeNumber) REFERENCES employees(EmployeeNumber)
);
select * from tenure;