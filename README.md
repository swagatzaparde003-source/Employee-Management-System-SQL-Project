# 👨‍💼 Employee Management System SQL Project

## 📌 Project Overview
This project focuses on analyzing employee data using SQL to generate meaningful business insights.  
It simulates a real-world Employee Management System where multiple datasets are connected and analyzed.

The project demonstrates strong SQL skills including:
- Joins
- Group By
- Aggregate Functions
- Subqueries
- Data Analysis Techniques

---

## 🎯 Objectives
- Analyze employee distribution across departments
- Understand salary and bonus trends
- Track leave and attendance patterns
- Evaluate employee qualifications and skills
- Generate payroll insights

---

## 🗂️ Dataset Description
The project uses multiple related tables:

- **Employee** – Basic employee details  
- **JobDepartment** – Department and job roles  
- **Salary_Bonus** – Salary and bonus information  
- **Qualification** – Employee qualifications  
- **EmployeeLeaves** – Leave records  
- **Payroll** – Monthly salary transactions  

All tables are connected using **Primary Keys** and **Foreign Keys**.

---

## 🧠 Key SQL Concepts Used
- INNER JOIN
- GROUP BY
- ORDER BY
- Aggregate Functions (SUM, AVG, COUNT, MAX)
- Subqueries
- Date Functions

---

## 📊 Key Analysis & Insights

### 🔹 Employee Insights
- Total number of employees in the organization
- Department-wise employee distribution
- Average salary per department

### 🔹 Job Role & Department Analysis
- Highest paying job roles
- Salary distribution across departments
- Total salary allocation by department

### 🔹 Qualification & Skills Analysis
- Employees with qualifications
- Roles requiring maximum qualifications
- Employees with highest qualifications

### 🔹 Leave & Absence Patterns
- Year with highest leave records
- Average leave per department
- Employees with maximum leaves

### 🔹 Payroll & Compensation Analysis
- Total monthly payroll processing
- Average bonus per department
- Departments receiving highest bonuses

---

## 📈 Sample Query

```sql
SELECT jd.jobDept, AVG(p.TotalAmount) AS avg_salary
FROM payroll p
JOIN jobdepartment jd
ON p.jobID = jd.jobID
GROUP BY jd.jobDept
ORDER BY avg_salary DESC;
