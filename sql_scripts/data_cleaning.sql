-- Create database
CREATE DATABASE hospital_management;
USE hospital_management;

CREATE TABLE patients_clean AS
SELECT 
    patient_id,
    `name`,
    age,
    gender,
    `condition`,
    admission_date,
    discharge_date,
    department,
    insurance_type,
    treatment_cost,
    readmission_30_days,
    -- Calculate length of stay
    CASE 
        WHEN discharge_date IS NOT NULL AND discharge_date != '' THEN DATEDIFF(discharge_date, admission_date)
        WHEN discharge_date IS NULL AND admission_date != '' THEN DATEDIFF(CURDATE(), admission_date)
        ELSE NULL
    END AS length_of_stay,
    -- Categorize patients by age group
    CASE 
        WHEN age < 18 THEN 'Pediatric'
        WHEN age BETWEEN 18 AND 35 THEN 'Young Adult'
        WHEN age BETWEEN 36 AND 55 THEN 'Adult'
        WHEN age BETWEEN 56 AND 75 THEN 'Senior'
        ELSE 'Elderly'
    END AS age_group
FROM patients
WHERE admission_date IS NOT NULL AND admission_date != '';

CREATE TABLE staff_clean AS
SELECT 
    staff_id,
    name,
    role,
    department,
    specialty,
    hire_date,
    salary,
    overtime_hours,
    -- Calculate years of experience
    TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS years_of_experience,
    -- Calculate total compensation (salary + overtime)
    salary + (overtime_hours * (salary / 2000)) AS total_compensation
FROM staff;

CREATE TABLE appointments_clean AS
SELECT 
    appointment_id,
    patient_id,
    staff_id,
    appointment_date,
    duration_minutes,
    status,
    department,
    -- Extract date parts for analysis
    YEAR(appointment_date) AS appointment_year,
    MONTH(appointment_date) AS appointment_month,
    DAYNAME(appointment_date) AS appointment_day,
    HOUR(appointment_date) AS appointment_hour
FROM appointments;

select* 
from staff_clean;