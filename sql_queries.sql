create database patient_appointment_optimaization

use patient_appointment_optimaization

drop table patient_profile

select count(*) from patient_appointments

select count(*) from patient_profile

DESCRIBE patient_appointments

SELECT appointment_id, COUNT(*) c
FROM patient_appointments
GROUP BY appointment_id
HAVING c > 1
ORDER BY c DESC
LIMIT 20

SELECT
  SUM(patient_id IS NULL)          AS null_patient_id,
  SUM(appointment_id IS NULL)      AS null_appointment_id,
  SUM(appointment_date IS NULL)    AS null_appointment_date,
  SUM(booking_date IS NULL)        AS null_booking_date,
  SUM(department IS NULL)          AS null_department,
  SUM(appointment_status IS NULL)  AS null_status,
  SUM(no_show IS NULL)             AS null_no_show,
  SUM(payment_method IS NULL)      AS null_payment_method
FROM patient_appointments

SELECT
  SUM(patient_id IS NULL) AS null_patient_id,
  SUM(full_name IS NULL)  AS null_full_name,
  SUM(age IS NULL)        AS null_age,
  SUM(gender IS NULL)     AS null_gender,
  SUM(city IS NULL)       AS null_city
FROM patient_profile


How many total appointments are booked?
SELECT COUNT(*) AS total_appointments
FROM patient_appointments;


-- How many patients are in the database?
SELECT COUNT(DISTINCT patient_id) AS total_patients
FROM patient_profile;

-- What is the average consultation fee by department?
SELECT department, AVG(consultation_fee) AS avg_fee
FROM patient_appointments
WHERE consultation_fee IS NOT NULL
GROUP BY department;


-- Which doctor had the highest number of appointments?
SELECT doctor_name, COUNT(*) AS total_appointments
FROM patient_appointments
GROUP BY doctor_name
ORDER BY total_appointments DESC
LIMIT 1;


 -- What percentage of appointments were no-shows?
SELECT 
    (SUM(CASE WHEN no_show = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS no_show_percentage
FROM patient_appointments;

-- Which city has the highest number of patients?
SELECT city, COUNT(*) AS total_patients
FROM patient_profile
GROUP BY city
ORDER BY total_patients DESC
LIMIT 5;

-- What is the average lead time (days between booking_date & appointment_date)?
SELECT AVG(DATEDIFF(appointment_date, booking_date)) AS avg_lead_time
FROM patient_appointments;

-- What is the payment method usage distribution?
SELECT payment_method, COUNT(*) AS total_transactions
FROM patient_appointments
WHERE payment_method IS NOT NULL
GROUP BY payment_method
ORDER BY total_transactions DESC;

-- Who are the top 5 patients who spent the most money?
SELECT p.full_name, SUM(a.consultation_fee) AS total_spent
FROM patient_appointments a
JOIN patient_profile p ON a.patient_id = p.patient_id
WHERE a.payment_status = 'Paid'
GROUP BY p.full_name
ORDER BY total_spent DESC
LIMIT 5;

-- What is the gender distribution of patients?
SELECT gender, COUNT(*) AS total_patients
FROM patient_profile
GROUP BY gender;

-- What is the most common blood group among patients?
SELECT blood_group, COUNT(*) AS total_count
FROM patient_profile
GROUP BY blood_group
ORDER BY total_count DESC
LIMIT 1;

-- -What are the monthly appointment trends?
SELECT DATE_FORMAT(appointment_date, '%Y-%m') AS month, COUNT(*) AS total_appointments
FROM patient_appointments
GROUP BY month
ORDER BY month;

-- Which doctor generated the highest revenue?
SELECT doctor_name, SUM(consultation_fee) AS total_revenue
FROM patient_appointments
WHERE payment_status = 'Paid'
GROUP BY doctor_name
ORDER BY total_revenue DESC
LIMIT 1;

-- Which department has the highest no-show rate?
SELECT department,
       (SUM(CASE WHEN no_show = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS no_show_rate
FROM patient_appointments
GROUP BY department
ORDER BY no_show_rate DESC
LIMIT 1;

-- Who are the patients with the highest number of cancellations?
SELECT p.full_name, COUNT(*) AS cancelled_appointments
FROM patient_appointments a
JOIN patient_profile p ON a.patient_id = p.patient_id
WHERE a.appointment_status = 'Cancelled'
GROUP BY p.full_name
ORDER BY cancelled_appointments DESC
LIMIT 5;

-- What is the average BMI of patients?
SELECT 
    ROUND(AVG(weight / POWER(height/100, 2)),2) AS avg_bmi
FROM patient_profile;

 -- What is the average age of patients visiting each department?
SELECT a.department, AVG(p.age) AS avg_age
FROM patient_appointments a
JOIN patient_profile p ON a.patient_id = p.patient_id
GROUP BY a.department
ORDER BY avg_age DESC;







