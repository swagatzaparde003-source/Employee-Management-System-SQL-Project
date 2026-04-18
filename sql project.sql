create database employee_db;
use employee_db;


RENAME TABLE leaves TO empleaves ;
 
 alter table employee
add primary key (empID);

 alter table jobdepartment
add primary key (jobID);

alter table empleaves 
add primary key (leaveID);

alter table payroll 
add primary key (payrollID);  

alter table qualification 
add primary key (qualID);

alter table salary_bonus 
add primary key (salaryID);


alter table employee
add constraint fk_emp_job
foreign key (jobID)
references jobdepartment(jobID);


alter table  qualification
add constraint fk_quali_emp
foreign key (empID)
references  employee (empID);

alter table payroll 
add constraint fk_pay_emp
foreign key (jobID)
references employee (jobID); 

alter table empleaves 
add constraint fk_leave_emp
foreign key (empID)
references employee (jobID);

alter table salary_bonus 
add constraint fk_salary_job 
foreign key (jobID)
references jobdepartment(jobID); 

alter table payroll 
add constraint fk_pay_job
foreign key (jobID) 
references  jobdepartment (jobID);
 
alter table payroll 
add constraint fk_pay_salary
foreign key (salaryID)
references  salary_bonus (salaryID); 
 
 alter table payroll
 add constraint fk_leave_pay 
 foreign key (empID)
 references  empleaves (empID) ;
 
select *from employee;
select *from jobdepartment;
select *from salary_bonus;
select *from payroll;
select *from qualification;
select *from empleaves;
 
 -- EMPLOYEE INSIGHTS
 
-- 1) How many unique employees are currently in the system?
select *from employee;
SELECT COUNT(DISTINCT empID) AS total_employees
FROM employee;

-- 2) Which departments have the highest number of employees?
select *from employee;
select *from jobdepartment;

SELECT jd.jobDept, COUNT(e.empID) AS total_employees
FROM employee e
JOIN jobdepartment jd
ON e.jobID = jd.jobID
GROUP BY jd.jobDept
ORDER BY COUNT(e.empID) DESC;

-- 3) What is the average salary per department?
select *from jobdepartment;
select *from payroll;
select *from salary_bonus;

SELECT jd.jobDept, AVG(p.TotalAmount) AS avg_salary
FROM payroll p
JOIN jobdepartment jd
ON p.jobID = jd.jobID
GROUP BY jd.jobDept
ORDER BY avg_salary DESC;



-- 4) Who are the top 5 highest-paid employees?
select *from payroll;

SELECT e.empID, e.firstname, e.lastname, p.TotalAmount
FROM employee e
JOIN payroll p
ON e.empID = p.empID
ORDER BY p.TotalAmount DESC
LIMIT 5;

-- 5) What is the total salary expenditure across the company?
select *from payroll;
SELECT SUM(TotalAmount) AS total_salary_expenditure
FROM payroll;
 
 
 -- JOB ROLE AND DEPARTMENT ANALYSIS
 
-- 1) How many different job roles exist in each department?
select *from employee;
select *from qualification;
SELECT COUNT(DISTINCT e.empID) AS total_employees_with_qualification
FROM employee e
JOIN qualification q
ON e.empID = q.empID;

-- 2) Which job roles offer the highest salary?

SELECT jd.Name AS job_role, MAX(sb.amount) AS highest_salary
FROM jobdepartment jd
JOIN salary_bonus sb
ON jd.jobID = sb.jobID
GROUP BY jd.Name
ORDER BY highest_salary DESC
LIMIT 1;

-- 3) Which departments have the highest total salary allocation?

SELECT jd.jobDept, SUM(sb.amount) AS total_salary
FROM jobdepartment jd
JOIN salary_bonus sb
ON jd.jobID = sb.jobID
GROUP BY jd.jobDept
ORDER BY total_salary DESC;


-- . QUALIFICATION AND SKILLS ANALYSIS

-- 1) How many employees have at least one qualification listed?

SELECT COUNT(DISTINCT e.empID) AS total_employees_with_qualification
FROM employee e
JOIN qualification q
ON e.empID = q.empID;

-- 2) Which positions require the most qualifications?

SELECT Position, COUNT(*) AS total_qualifications
FROM qualification
GROUP BY Position
ORDER BY total_qualifications DESC;

-- 3) Which employees have the highest number of qualifications?

SELECT e.empID, e.firstname, e.lastname, COUNT(q.qualID) AS total_qualifications
FROM employee e
JOIN qualification q
ON e.empID = q.empID
GROUP BY e.empID, e.firstname, e.lastname
ORDER BY total_qualifications DESC;

-- LEAVE AND ABSENCE PATTERNS

-- 1) Which year had the most employees taking leaves?

SELECT YEAR(date) AS year, COUNT(DISTINCT empID) AS total_employees
FROM empleaves
GROUP BY YEAR(date)
ORDER BY total_employees DESC;

-- 2) What is the average number of leave days taken by its employees per department?

SELECT jd.jobDept, AVG(leave_count) AS avg_leave_days
FROM (
    SELECT empID, COUNT(*) AS leave_count
    FROM empleaves
    GROUP BY empID
) AS emp_leaves
JOIN employee e
ON emp_leaves.empID = e.empID
JOIN jobdepartment jd
ON e.jobID = jd.jobID
GROUP BY jd.jobDept;


-- 3) Which employees have taken the most leaves?

SELECT e.empID, e.firstname, e.lastname, COUNT(l.leaveID) AS total_leaves
FROM employee e
JOIN empleaves l
ON e.empID = l.empID
GROUP BY e.empID, e.firstname, e.lastname
ORDER BY total_leaves DESC;

-- 4) What is the total number of leave days taken company-wide?

SELECT COUNT(*) AS total_leave_days
FROM empleaves;


-- PAYROLL AND COMPENSATION ANALYSIS

-- 1) What is the total monthly payroll processed?

SELECT YEAR(date) AS year, MONTH(date) AS month,
SUM(TotalAmount) AS total_monthly_payroll
FROM payroll
GROUP BY YEAR(date), MONTH(date)
ORDER BY year, month;

-- 2) What is the average bonus given per department?

SELECT jd.jobDept, AVG(sb.bonus) AS avg_bonus
FROM salary_bonus sb
JOIN jobdepartment jd
ON sb.jobID = jd.jobID
GROUP BY jd.jobDept
ORDER BY avg_bonus DESC;

-- 3) Which department receives the highest total bonuses?

SELECT jd.jobDept, SUM(sb.bonus) AS total_bonus
FROM salary_bonus sb
JOIN jobdepartment jd
ON sb.jobID = jd.jobID
GROUP BY jd.jobDept
ORDER BY total_bonus DESC;

-- 4) What is the average value of total_amount after considering leave deductions?

SELECT AVG(TotalAmount) AS avg_final_salary
FROM payroll;