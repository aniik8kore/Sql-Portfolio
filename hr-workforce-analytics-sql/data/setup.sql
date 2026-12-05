-- ============================================
-- HR Workforce Analytics: setup script
-- Database: PostgreSQL
-- Creates 3 tables with synthetic data:
--   departments (6 rows), employees (200 rows),
--   performance_reviews (generated from employees)
-- ============================================

DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- 1. Departments
CREATE TABLE departments (
    dept_id   INTEGER PRIMARY KEY,
    dept_name TEXT,
    location  TEXT
);

INSERT INTO departments VALUES
(1, 'Engineering', 'Pune'),
(2, 'Sales',       'Mumbai'),
(3, 'HR',          'Pune'),
(4, 'Finance',     'Mumbai'),
(5, 'Marketing',   'Nagpur'),
(6, 'Operations',  'Nashik');

-- 2. Employees
CREATE TABLE employees (
    emp_id     INTEGER PRIMARY KEY,
    first_name TEXT,
    last_name  TEXT,
    gender     TEXT,
    dept_id    INTEGER REFERENCES departments(dept_id),
    job_level  TEXT,
    salary     INTEGER,
    hire_date  DATE,
    city       TEXT,
    status     TEXT,
    exit_date  DATE
);

INSERT INTO employees
    (emp_id, first_name, last_name, gender, dept_id,
     job_level, salary, hire_date, city, status)
SELECT
    g,
    (ARRAY['Aarav','Diya','Rohan','Meera','Kabir','Isha','Arjun','Sara',
           'Vikram','Neha','Ananya','Aditya','Priya','Karan','Riya'])[(g - 1) % 15 + 1],
    (ARRAY['Sharma','Patil','Deshmukh','Joshi','Kulkarni','Mehta','Shah','Iyer'])[(g * 3) % 8 + 1],
    (ARRAY['Male','Female','Male','Female','Male','Female','Male','Female',
           'Male','Female','Female','Male','Female','Male','Female'])[(g - 1) % 15 + 1],
    (g * 5) % 6 + 1,
    (ARRAY['Junior','Mid','Senior','Lead'])[(g * 7) % 4 + 1],
    300000 + ((g * 7) % 4) * 250000 + ((g * 37) % 50) * 5000 + ((g * 5) % 6 + 1) * 20000,
    DATE '2015-01-01' + ((g * 53) % 3000),
    (ARRAY['Pune','Mumbai','Nagpur','Nashik','Aurangabad','Thane'])[g % 6 + 1],
    CASE WHEN g % 9 = 0 THEN 'Resigned' ELSE 'Active' END
FROM generate_series(1, 200) AS g;

UPDATE employees
SET exit_date = hire_date + (400 + emp_id % 300)
WHERE status = 'Resigned';

-- 3. Performance reviews (only for years the person was employed)
CREATE TABLE performance_reviews (
    review_id   SERIAL PRIMARY KEY,
    emp_id      INTEGER REFERENCES employees(emp_id),
    review_year INTEGER,
    rating      INTEGER
);

INSERT INTO performance_reviews (emp_id, review_year, rating)
SELECT e.emp_id, y, 1 + (e.emp_id * y * 13) % 5
FROM employees e
CROSS JOIN generate_series(2022, 2024) AS y
WHERE e.hire_date < make_date(y, 1, 1)
  AND (e.exit_date IS NULL OR e.exit_date >= make_date(y, 1, 1));
