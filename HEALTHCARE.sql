USE HEALTHCARE

SELECT * FROM ADMISSIONS
SELECT COUNT(*) FROM ADMISSIONS

SELECT * FROM billing
SELECT COUNT(*) FROM billing

SELECT * FROM departments


SELECT * FROM lab_results
SELECT COUNT(*) FROM lab_results

SELECT * FROM patients
SELECT COUNT(*) FROM patients

SELECT * FROM doctors
SELECT COUNT(*) FROM doctors

1. FIND OUT THE TOTAL REVENUE
SELECT SUM(TOTAL_BILL) AS TOTAL_REVENUE 
FROM BILLING ;

2. find out the year wise revenue

select 
    YEAR(bill_date) as year,
    SUM(TOTAL_BILL) AS TOTAL_REVENUE 
from billing
    group by YEAR(bill_date)
    order by year


3. find out the diagonosis and doctors name mostly patients consulting

select 
   a.diagnosis,
   CONCAT(d.first_name, ' ',d.last_name) as doctor_name,
   count(distinct a.patient_id) as patient_count
from admissions a
inner join doctors d
on a.doctor_id = d.doctor_id
group by
     a.diagnosis,
     d.first_name,
     d.last_name
order by
  patient_count  desc;

4. find out the sum total amount of consultation_fee	treatment_cost	medicine_cost	room_charges

select 
   sum(consultation_fee) as total_consultation_fee,
   sum(treatment_cost)   as total_treatment_cost,
   sum(medicine_cost) as total_medicine_cost,
   sum(room_charges) as total_room_charges
from billing;

5.find out the Cardiology specialization doctors   name list and their consultaion fee desc,experience_years
    
select
  concat(first_name,' ',last_name) as doctors_name,
    consultation_fee,
    experience_years,
from doctors
where specialization = 'cardiology'
order by 
    consultation_fee, 
    experience_years desc


6. number of patients in gender

select
   gender
   from patients
   group by gender

   SELECT 
    gender,
    COUNT(*) AS patient_count
FROM patients
GROUP BY gender
ORDER BY patient_count DESC;

7.
select * from patients

alter table patients
add clean_reg_date date

update patients
set clean_reg_date = case
when registration_date like '_-_-_'
then TRY_CONVERT(registration_date, '%Y-%m-%d')
when registration_date like '_-_-_'


--------------------Q:1
/*MONTHLY REVENUE*/

       SELECT 
       EOMONTH(Bill_date) AS revenue_month, 
       SUM(TOTAL_BILL ) AS TOTAL_REVENUE_MONTHWISE 
       FROM BILLING 
       GROUP BY EOMONTH(BILL_date);

       -----------------------q2
/* MONTH OVER MONTH REVENUE GROWTH*/


-------------------------------Q3
/*Department-wise Revenue & Patient Count*/
SELECT 
    d.department_name,
    COUNT(DISTINCT a.patient_id) AS patient_count,
    SUM(b.total_bill) AS department_revenue
FROM departments d
JOIN admissions a
ON d.department_id = a.department_id
JOIN billing b 
ON a.admission_id = b.admission_id
GROUP BY d.department_id, 
d.department_name
ORDER BY department_revenue DESC;

----------Q4
/*Top Doctors by Revenue Generating*/
SELECT 
  TOP 5
 d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    d.specialization,
    SUM(b.total_bill) AS total_revenue_generated
FROM doctors doc
JOIN admissions a 
ON d.doctor_id = a.doctor_id
JOIN billing b 
ON a.admission_id = b.admission_id
GROUP BY doc.doctor_id, doc.first_name, doc.last_name, doc.specialization
ORDER BY total_revenue_generated DESC


SELECT
    TOP 5
    doc.doctor_id,
    CONCAT(doc.first_name, ' ', doc.last_name) AS doctor_name,
    doc.specialization,
    SUM(b.total_bill) AS total_revenue_generated
FROM doctors doc
JOIN admissions a
ON doc.doctor_id = a.doctor_id
JOIN billing b
ON a.admission_id = b.admission_id
GROUP BY doc.doctor_id, doc.first_name, doc.last_name, doc.specialization
ORDER BY total_revenue_generated DESC;


--------1
/*total patient 

-----------ranking the doctors within each department*/

with doctorsrevenue as (
  select 
        concat(d.first_name, ' ',d.last_name) as doctor_name,
     de.department_id,
    de.department_name,
    d.doctor_id,
   sum(b.total_bill)as total_revenue
from doctors d
join departments d
on de.department_id = d.department_id
join billing b



WITH DoctorRevenue AS (
    SELECT 
        doc.department_id,
        d.department_name,
        doc.doctor_id,
        CONCAT(doc.first_name, ' ', doc.last_name) AS doctor_name,
        SUM(b.total_bill) AS total_revenue
    FROM doctors_table doc
    JOIN department_table d ON doc.department_id = d.department_id
    JOIN admission_table a ON doc.doctor_id = a.doctor_id
    JOIN billing_table b ON a.admission_id = b.admission_id
    GROUP BY doc.department_id, d.department_name, doc.doctor_id, doc.first_name, doc.last_name
)
SELECT 
    department_name,
    doctor_name,
    total_revenue,
    RANK() OVER (PARTITION BY department_id ORDER BY total_revenue DESC) AS revenue_rank
FROM DoctorRevenue;
----------------
SELECT 
    d.department_name,
    CONCAT(doc.first_name, ' ', doc.last_name) AS doctor_name,
    SUM(b.total_bill) AS total_revenue,
    RANK() OVER (PARTITION BY doc.department_id ORDER BY SUM(b.total_bill) DESC) AS revenue_rank
FROM doctors_table doc[cite: 6]
JOIN department_table d ON doc.department_id = d.department_id
JOIN admission_table a ON doc.doctor_id = a.doctor_id[cite: 3, 6]
JOIN billing_table b ON a.admission_id = b.admission_id[cite: 2, 3]
GROUP BY doc.department_id, d.department_name, doc.doctor_id, doc.first_name, doc.last_name;


select 
  de.department_name,
  CONCAT(d.first_name,' ',d.last_name) as doctors_name,
  d.doctors_id,
  sum(b.total_bill) as total_revenue,
   RANK() OVER (PARTITION BY doc.department_id ORDER BY SUM(b.total_bill) DESC) AS revenue_rank
   from department de
   join doctors d
   on de.department_id = d.department_id
   join billing b
   on 

   -----------------Patient Analysis

   SELECT COUNT(DISTINCT patient_id)as total_patients
   from patients;

   SELECT
    gender,
    COUNT(DISTINCT patient_id) AS total_patients
FROM patients
GROUP BY gender;

-------Patient Readmission Analysis

SELECT
    p.patient_id,
    COUNT(a.admission_id) AS total_admissions
FROM patients p
JOIN admissions a
    ON p.patient_id = a.patient_id
GROUP BY p.patient_id
HAVING COUNT(a.admission_id) > 1
ORDER BY total_admissions DESC;


------------------Top 10 Diagnosis by Frequency
SELECT top 10
    diagnosis,
    COUNT(*) AS diagnosis_count
FROM admissions
GROUP BY diagnosis
ORDER BY diagnosis_count DESC


       
------------------Patient Segmentation by Age Group
SELECT
    CASE
        WHEN age < 18 THEN 'Under 18'
        WHEN age BETWEEN 18 AND 35 THEN '18-35'
        WHEN age BETWEEN 36 AND 50 THEN '36-50'
        WHEN age BETWEEN 51 AND 65 THEN '51-65'
        ELSE 'Above 65'
    END AS age_group,
    COUNT(DISTINCT patient_id) AS total_patients
FROM patients
WHERE age IS NOT NULL
GROUP BY
    CASE
        WHEN age < 18 THEN 'Under 18'
        WHEN age BETWEEN 18 AND 35 THEN '18-35'
        WHEN age BETWEEN 36 AND 50 THEN '36-50'
        WHEN age BETWEEN 51 AND 65 THEN '51-65'
        ELSE 'Above 65'
    END
ORDER BY MIN(age);

---------------------------------------------

SELECT * FROM DOCTORS
SELECT * FROM ADMISSIONS
SELECT COUNT(*) FROM ADMISSIONS

SELECT * FROM billing
SELECT COUNT(*) FROM billing

SELECT * FROM departments


SELECT * FROM lab_results
SELECT COUNT(*) FROM lab_results

SELECT * FROM patients
SELECT COUNT(*) FROM patients

SELECT * FROM doctors
SELECT COUNT(*) FROM doctors;

SELECT 'departments'  as  dept ,count(*) as row_count from departments
union all
select 'doctors',count(*) from doctors
union all
select 'patients',count(*) from patients
union all
select 'admissions',count(*) from admissions
union all
select 'billing',count(*) from billing
union all
select 'lab_result',count(*) from lab_results;

----checking null values
select 
sum(case when phone =''or phone is null then 1 else 0 end) as null_phone,
sum(case when email =''or email is null then 1 else 0 end) as null_email,
sum(case when gender =''or gender is null then 1 else 0 end) as null_gender
from doctors;

---------discover inconsistant gender values
select gender,count(*) as count from doctors
group by gender

------checking for duplicate 
select first_name, last_name, department_id,count(*) as cnt
from doctors
group by first_name,last_name,department_id
having count(*) >1;

----
alter table patients
add clean_reg_date  date;

update patients
set clean_reg_date = case 
when registration_date like '___-__-__'
then try_convert(date,registration_date,23)
when registration_date like '__-__-___'
then try_convert(date,registration_date, 105)
when registration_date like '__\__\___'
then  try_convert(date,registration_date, 103)
else null
end;

select *from patients

select distinct(city) from patients

update patients set city ='banglore' where city ='bengaluru';
update patients set city ='mumbai' where city ='bombay';
update patients set city ='kolkata' where city ='calcutta';

select admission_id ,admission_date ,discharge_date
from admissions
where discharge_date !='' and discharge_date <admission_date;

update admissions
set discharge_date =null
where discharge_date !=''and  discharge_date <admission_date;

-----find admission with non_existent doctor_id

select admission_id,doctor_id
from admissions
where doctor_id not in (select doctor_id from doctors);

update admissions 
set doctor_id = 26
where doctor_id not in (select doctor_id from doctors);


---mismatched in bill total
select bill_id,
consultation_fee + treatment_cost+medicine_cost + room_charges as calculated_bill, total_bill,
total_bill -(consultation_fee + treatment_cost+medicine_cost + room_charges) as difference
from billing
where total_bill!= consultation_fee + treatment_cost+medicine_cost + room_charges;

update billing
set   total_bill = consultation_fee + treatment_cost+medicine_cost + room_charges
where  total_bill!= consultation_fee + treatment_cost+medicine_cost + room_charges;


----part 2
------1. total patient,total admission, total revenue,avg revenue per patient

select * from patients;

select 
   count(distinct a.patient_id) as total_patient,
    count(*) as total_admission,
round(sum(b.total_bill),2) as total_revenue,
round(sum(b.total_bill)/count(distinct a.patient_id),2) as avg_revenue_per_pat
from admissions a
join billing b
on a.admission_id =b.admission_id
where a.status ='discharged';

---monthly trend
----Monthly trend
SELECT 
    FORMAT(a.admission_date, 'yyyy-MM') AS month,
    COUNT(DISTINCT a.admission_id) AS total_admission,
    ROUND(SUM(b.total_bill), 2) AS monthly_revenue
FROM admissions a
JOIN billing b 
    ON a.admission_id = b.admission_id
WHERE a.status = 'Discharged'
GROUP BY FORMAT(a.admission_date, 'yyyy-MM')
ORDER BY month;

---month over month revenue growth

WITH monthly_rev AS (
    SELECT 
        FORMAT(a.admission_date, 'yyyy-MM') AS month,
        ROUND(SUM(b.total_bill), 2) AS revenue
    FROM admissions a
    JOIN billing b
        ON a.admission_id = b.admission_id
    WHERE a.status = 'Discharged'
    GROUP BY FORMAT(a.admission_date, 'yyyy-MM')
)
SELECT 
    month, 
    revenue,
    LAG(revenue) OVER (ORDER BY month) AS prev_month_rev,
    ROUND((revenue - LAG(revenue) OVER (ORDER BY month)) * 100.0 / NULLIF(LAG(revenue) OVER (ORDER BY month), 0), 2) AS mom_growth_pct
FROM monthly_rev
ORDER BY month;

-----doctors dep analysis
---dept wise revenue and patient count
SELECT 
    d.department_name, 
    COUNT(DISTINCT a.patient_id) AS unique_patients,
    COUNT(*) AS total_admissions,
    ROUND(SUM(b.total_bill), 2) AS dept_revenue,
    ROUND(AVG(b.total_bill), 2) AS avg_bill_per_pat
FROM departments d
JOIN admissions a
    ON d.department_id = a.department_id
JOIN billing b
    ON a.admission_id = b.admission_id
WHERE a.status = 'Discharged'
GROUP BY d.department_name
ORDER BY dept_revenue DESC;

----top doctors by revenu generated

---Top doctors by revenue generated
SELECT TOP 10 
    CONCAT(d.first_name, ' ', d.last_name) AS doc_name, 
    d.specialization,
    COUNT(DISTINCT a.patient_id) AS pat_treated,
    ROUND(SUM(b.total_bill), 2) AS total_rev,
    ROUND(SUM(b.total_bill) * 1.0 / NULLIF(COUNT(DISTINCT a.patient_id), 0), 2) AS avg_rev_per_pat
FROM doctors d
JOIN admissions a
    ON d.doctor_id = a.doctor_id
JOIN billing b
    ON a.admission_id = b.admission_id
    where a.status ='discharged'
GROUP BY 
d.doctor_id,
    d.first_name, 
    d.last_name, 
    d.specialization
ORDER BY total_rev DESC;

--- Ranking the doctors within each department
WITH doc_rev AS (
    SELECT 
        d.department_name, 
        dr.doctor_id,
        CONCAT(dr.first_name, ' ', dr.last_name) AS doc_name,
        COUNT(DISTINCT a.patient_id) AS pat_treated,
        ROUND(SUM(b.total_bill), 2) AS total_rev
    FROM doctors dr
    JOIN departments d
        ON dr.department_id = d.department_id
    JOIN admissions a
        ON dr.doctor_id = a.doctor_id
    JOIN billing b
        ON a.admission_id = b.admission_id
    WHERE a.status = 'Discharged'
    GROUP BY 
        d.department_name, 
        dr.doctor_id, 
        dr.first_name, 
        dr.last_name
)
SELECT 
    department_name, 
    doc_name, 
    pat_treated, 
    total_rev,
    RANK() OVER (PARTITION BY department_name ORDER BY total_rev DESC) AS doc_rank
FROM doc_rev
ORDER BY department_name, doc_rank;
----patient analyysis

----patient readmission analysis
---Patient readmission analysis
WITH pat_visit AS (
    SELECT 
        patient_id, 
        admission_id, 
        admission_date,
        LAG(discharge_date) OVER (PARTITION BY patient_id ORDER BY admission_date) AS prev_discharge
    FROM admissions
    WHERE status = 'Discharged'
      AND discharge_date IS NOT NULL
)
SELECT 
    COUNT(*) AS total_discharged,
    SUM(
        CASE 
            WHEN prev_discharge IS NOT NULL 
                 AND DATEDIFF(day, prev_discharge, admission_date) BETWEEN 0 AND 30 
            THEN 1 
            ELSE 0 
        END
    ) AS readmissions_30days,
round(sum(case
when prev_discharge is not null
and datediff(day,prev_discharge,admission_date)
between 0 and 30
then 1
else 0
end)* 100/nullif(count(*),0),2) as readnission_rate_pct
FROM pat_visit;

-- Top 10 Diagnosis by frequency
select top 10 a.diagnosis,
count(Distinct a.admission_id) as tot_cases,
round(avg(cast(b.total_bill as decimal(18,2))),2) as aqvg_treatment_cost,
round(avg(case
when a.discharge_date is not null then CAST(datediff(day, a.admission_date, a.discharge_date) as decimal(10,2)) else null
end),1) as avg_stay_days
from admissions a
join billing b
on a.admission_id = b.admission_id
where a.status = 'Discharged'
group by a.diagnosis
order by tot_cases desc;

----billing analysis & financial

select b.payment_mode,
count(*) as bill_count,
round(sum(b.total_bill),2) as total_revenue,
round(sum(b.total_bill)* 100.0/
sum(sum(b.total_bill)) over(),2 ) as rev_pct
from billing b
join
admissions a
on a.admission_id  = b.admission_id
where a.status = 'discharged' and b.payment_mode is not null
group by b.payment_mode
order by total_revenue desc;

----insurance provider revenue analysis
select b.insurance_provider,
count(*) as claims,
ROUND(sum(b.total_bill),2)as total_billed,
ROUND(avg(b.total_bill),2) as avg_claim_value
from billing b
join admissions a
on a. admission_id= b. admission_id
where a. status= 'discharged'
and b.insurance_provider != 'none'
and b. insurance_provider is not null
group by b.insurance_provider
order by total_billed desc;

----abnormality rate by typeselect

select test_name, count(*) as total_test,
sum(case when result_status ='abnormal' then 1 else 0 end)as abnormal_count,
round(sum(case when result_status ='abnormal' then 1 else 0 end)*100.0/count(*),2)
as abnormality_rate_pct
from lab_results
where result_status in ('normal,abnormal')
group by test_name
order by abnormality_rate_pct desc;

-----city wise revenue&patient distribution
select distinct city from patients;

select top 5
p.city,
  count(distinct p.patient_id) as total_past,
count(distinct a.admission_id) as total_admission,
round(sum(b.total_bill),2) as total_revenue,
round(avg(b.total_bill),2)as avg_bill
from patients p
join admissions a
on p.patient_id = a.patient_id
join billing b
on a.admission_id = b.admission_id
where a.status ='discharged'
group by p.city
order by total_revenue desc;

