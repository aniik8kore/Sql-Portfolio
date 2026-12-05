-- ============================================
-- Stage 1: Data Exploration
-- Project: HR Workforce Analytics
-- Database: PostgreSQL
-- ============================================

-- Q1: How many employees are in the table?
SELECT COUNT(emp_id) AS total_employees
FROM employees;

-- Q2: What does the data look like? (first 5 rows)
SELECT *
FROM employees
LIMIT 5;

-- Q3: Which job levels exist?
SELECT DISTINCT job_level
FROM employees;

-- Q4: Which cities do employees live in?
SELECT DISTINCT city
FROM employees;

-- Q5: Each employee's full name, department id and salary
SELECT
    CONCAT(first_name, ' ', last_name) AS full_name,
    dept_id AS department_id,
    salary
FROM employees;

-- Q6: Monthly salary per employee
-- Note: dividing by 12.0 (not 12) avoids integer division
SELECT
    CONCAT(first_name, ' ', last_name) AS full_name,
    ROUND(salary / 12.0, 2) AS monthly_salary
FROM employees;

-- Q7: Salary after a 10% raise
SELECT
    first_name,
    salary,
    salary * 1.10 AS salary_after_raise
FROM employees;

-- Q8: Which performance ratings exist? (data quality check)
SELECT DISTINCT rating
FROM performance_reviews;
