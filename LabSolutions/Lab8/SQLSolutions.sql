use qastore;

-- ex 2.1
-- ex2.1.1

SELECT *
FROM dept;

SELECT *
FROM salesperson;  -- from sales person

SELECT *
FROM sale;

SELECT *
FROM contact;

-- ex 2.1.2
/*
line 1
line 2
line 3
*/


-- ex 2.1.3

SELECT dept_no
FROM dept;

SELECT
	emp_no,
	last_name,
	tel
FROM salesperson;

SELECT
	company_no,
	order_no,
	order_value
FROM sale;

SELECT
	job_title,
	contact_name
FROM contact;

-- ex 2.2.1

SELECT *
FROM dept
ORDER BY dept_no;

SELECT *
FROM dept
ORDER BY manager;

SELECT
	emp_no,
	first_name,
	last_name
FROM salesperson
ORDER BY first_name,last_name;

SELECT
	order_date,
	order_value,
	order_no,
	emp_no
FROM sale
ORDER BY order_value,order_date desc;

--ex 2.2.2

SELECT *
FROM company
ORDER BY company_no desc;

SELECT *
FROM company
ORDER BY company_name desc;

SELECT
	company_order_no,
	order_no,
	company_no,
	contact_code
FROM sale
ORDER BY company_order_no,order_no desc;

SELECT
	order_value,
	order_date,
	company_no,
	order_no
FROM sale
ORDER BY order_value desc,order_date desc;

--ex 2.3
-- ex 2.3.1

SELECT 
	dept_no,
	dept_name,
	sales_target
FROM dept
WHERE sales_target > 15
ORDER BY sales_target;

SELECT 
	dept_no,
	dept_name,
	sales_target
FROM dept
WHERE sales_target <= 10
ORDER BY sales_target Desc;

SELECT
	order_no,
	order_value,
	order_date
FROM sale
WHERE order_date <= '2000-07-23';

SELECT 
	company_no,
	company_name,
	county
FROM company
WHERE county <> 'Devon';

-- 2.1.4 SELECT calculated / virtual column and alias
 -- a)
SELECT
	dept_no,
    dept_name,
    sales_target AS 'Old Sales Target',
	sales_target * 1.50 AS 'New Sales Target'
FROM dept;

-- b)
SELECT
	order_no,
    order_value AS 'Old Order Value',
    order_value * 0.50 AS 'New Order Value'
FROM sale;        

-- 2.1.5 SELECT with arithmetic operators
-- a)
SELECT
	first_name,
    last_name,
    salary * 1.50 AS 'New Salary',
    sales_target * 1.50 AS 'New Target',
    salary * 1.50 * 0.10 + sales_target * 1.50 * 0.20 AS 'Potential Bonus'
FROM salesperson; 

-- 2.1.6 SELECT with arithmetic operators using brackets
-- a)
SELECT
	first_name,
    last_name,
    salary * 1.50 AS 'New Salary',
    sales_target * 1.50 AS 'New Target',
    (((salary * 1.50) * 0.10) + ((sales_target * 1.50) * 0.20)) AS 'Potential Bonus'
FROM salesperson; 

-- 2.1.7 SELECT with arithmetic operator on text
-- a)
SELECT company_no,
CONCAT(contact_code,'/',contact_name,'/',job_title) AS 'Contact Details'
FROM contact;

-- 2.1.8 SELECT with DISTINCT
-- a)
SELECT DISTINCT
	company_no
FROM contact;

-- b)
SELECT DISTINCT
	company_no,
    contact_code
FROM sale;

-- ex 2.2.3

SELECT
	order_date,
    order_value,
    order_no,
    emp_no
FROM sale
ORDER BY order_date ASC, order_value ASC;

SELECT
	order_value,
    order_date,
    company_no,
    order_no
FROM sale
ORDER BY order_date DESC, order_value DESC;

-- 2.2.4 SELECT with ORDER BY using alias
-- a)
SELECT
	CONCAT(first_name,' ',last_name) AS 'Full Name',
    county,
    post_code
FROM salesperson
ORDER BY 'Full Name' ASC;

-- b)
SELECT
	salary + sales_target * 1.20 AS 'Potential Pay',
    emp_no
FROM salesperson
ORDER BY 'Potential Pay' DESC;

-- 2.3.2 SELECT with WHERE using logical operator
-- a)
SELECT
	dept_no,
    dept_name,
    sales_target
FROM dept
WHERE sales_target >= 15 AND sales_target <= 25
ORDER BY sales_target ASC;

-- b)
SELECT
	dept_no,
    dept_name,
    sales_target
FROM dept
WHERE sales_target <= 10 OR sales_target >= 40
ORDER BY sales_target DESC;

-- c)
SELECT
	order_no,
    order_value,
    order_date
FROM sale
WHERE order_date > '2000-07-01' AND order_date < '2000-09-01';    

-- d)
SELECT
	company_no,
    company_name,
    county
FROM company
WHERE SUBSTRING(company_name,1,1) >= 'H' AND SUBSTRING(company_name,1,1) <= 'J';

-- 2.3.3 SELECT with WHERE using BETWEEN
-- a)
SELECT
	dept_no,
    dept_name,
    sales_target
FROM dept
WHERE sales_target BETWEEN 15 AND 25
ORDER BY sales_target ASC;

-- b)
SELECT
	dept_no,
    dept_name,
    sales_target
FROM dept
WHERE sales_target NOT BETWEEN 10 AND 40
ORDER BY sales_target DESC;

-- c)
SELECT
	order_no,
    order_value,
    order_date
FROM sale
WHERE order_date BETWEEN '2000-07-01' AND '2000-08-31';   

-- d)
SELECT
	company_no,
    company_name,
    county
FROM company
WHERE SUBSTRING(company_name,1,1) BETWEEN 'H' AND 'J';

-- 2.3.4 SELECT with WHERE using IN
-- a)
SELECT
	first_name,
    last_name,
    county
FROM salesperson
WHERE county IN ('Hampshire', 'Kent', 'Surrey');

-- b)
SELECT
	first_name,
    last_name,
    dept_no
FROM salesperson
WHERE dept_no IN (2,3,4);

-- 2.3.5 SELECT with WHERE using LIKE
-- a)
SELECT *
FROM dept
WHERE dept_name LIKE 'C%';

-- b)
SELECT *
FROM dept
WHERE dept_name LIKE '%S';

-- c)
SELECT *
FROM dept
WHERE dept_name LIKE '%O%';

-- d)
SELECT *
FROM dept
WHERE dept_name LIKE '%M_';

-- 2.3.6 SELECT with WHERE using multiple AND / OR
-- a)
SELECT *
FROM sale
WHERE company_no = 3000 AND (order_value < 5 OR order_date < '2000-05-02');
