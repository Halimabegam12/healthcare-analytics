create database healthcare_db;
use healthcare_db;

CREATE TABLE patients (
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    blood_type VARCHAR(5),
    medical_condition VARCHAR(50),
    date_of_admission DATE,
    doctor VARCHAR(100),
    hospital VARCHAR(150),
    insurance_provider VARCHAR(50),
    billing_amount DECIMAL(12,2),
    room_number INT,
    admission_type VARCHAR(20),
    discharge_date DATE,
    medication VARCHAR(50),
    test_results VARCHAR(20),
    length_of_stay INT,
    admission_year INT,
    admission_month VARCHAR(15),
    age_group VARCHAR(10)
);
SELECT COUNT(*) FROM healthcare_db.patients;
TRUNCATE TABLE healthcare_db.patients;
SELECT COUNT(*) FROM healthcare_db.patients;
SET GLOBAL local_infile = 1;
USE healthcare_db;

LOAD DATA LOCAL INFILE 'C:/Users/halim/OneDrive/Desktop/Healthcare_Analysis/data/cleaned_healthcare_data.csv'
INTO TABLE patients
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;
SELECT COUNT(*) FROM patients;

use healthcare_db;
select * from patients limit 5;

-- Q1: Which medical condition has the highest average billing?
use healthcare_db;
select
medical_condition,
count(*) as total_patients,
round(avg(billing_amount),2) as avg_billing
from patients
group by medical_condition
order by avg_billing desc;

-- Q2: Does admission type affect length of stay?
use healthcare_db;
select
admission_type,
count(*) as total_patients,
round(avg(length_of_stay),2) as avg_stay
from patients
group by admission_type
order by avg_stay desc;

-- Q3: Monthly admissions trend
use healthcare_db;
select 
date_format(date_of_admission, '%Y-%m') as admission_month,
count(*) as total_admissions
from  patients
group by date_format(date_of_admission, '%Y-%m')
order by admission_month;

-- Q4: How does billing differ across insurance providers?
use healthcare_db;
select
insurance_provider,
count(*) as total_patients,
round(avg(billing_amount),2) as avg_billing,
round(sum(billing_amount),2) as total_billing
from patients
group by insurance_provider
order by total_billing desc;

-- Q5: How are conditions spread across age groups?
use healthcare_db;
select 
age_group,
medical_condition,
count(*) as total_patients
from patients
group by age_group, medical_condition
order by age_group, medical_condition;

-- Q6: % of Normal / Abnormal / Inconclusive results per condition
use healthcare_db;
select
medical_condition,
round(100 * sum(test_results = 'Abnormal') / count(*),2) as abnormal_pct,
round(100 * sum(test_results = 'Inconclusive') / count(*),2) as inconclusive_pct,
round(100 * sum(test_results = 'Normal') / count(*),2) as normal_pct
FROM patients
group by medical_condition
order by medical_condition;

