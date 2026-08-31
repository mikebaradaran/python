use qastore;

-- SELECT specifying columns
SELECT
	company_no,
    company_name,
    county
FROM company;


-- SELECT calculated / virtual column and alias
SELECT
	last_name,
    sales_target,
	sales_target * 1.2 AS 'New Sales Target'
FROM salesperson;

-- SELECT with DISTINCT
SELECT DISTINCT
	dept_no
FROM salesperson;

-- SELECT with ORDER BY ascending
SELECT *
FROM contact
ORDER BY company_no ASC,contact_code ASC;

-- SELECT with ORDER BY descending
SELECT *
FROM contact
ORDER BY company_no DESC,contact_code DESC;

-- SELECT with ORDER BY combination
SELECT *
FROM contact
ORDER BY company_no DESC,contact_code ASC;

-- SELECT with WHERE using relational operator
SELECT *
FROM sale
WHERE order_value > 5
ORDER BY order_no;

-- SELECT with WHERE using BETWEEN
SELECT *
FROM salesperson
WHERE sales_target BETWEEN 7 AND 12;

-- SELECT with WHERE using IN
SELECT *
FROM salesperson
WHERE first_name IN ('Ferne','Gertie','Hattie');

-- SELECT with WHERE using LIKE
SELECT *
FROM salesperson
WHERE first_name LIKE 'F%';

-- SELECT with WHERE using multiple AND / OR
SELECT *
FROM salesperson
WHERE county = 'Hampshire'
OR dept_no = 3
AND first_name = 'Karena';

-- JOIN of Department with Salesperson

SELECT
	D.dept_name,
    D.dept_no AS 'D Dept No',
    SP.dept_no AS 'SP Dept No',
    SP.emp_no,
    SP.first_name,
    SP.last_name
FROM dept D
INNER JOIN salesperson SP
ON D.dept_no = SP.dept_no
ORDER BY D.dept_name,SP.emp_no;

-- JOIN of Salesperson with Department
SELECT
	SP.emp_no,
    SP.first_name,
    SP.last_name,
	SP.dept_no AS 'SP Dept No',
    D.dept_no AS 'D Dept No',
    D.dept_name
FROM salesperson SP
INNER JOIN dept D
ON SP.dept_no = D.dept_no
ORDER BY SP.emp_no;


-- OUTER JOIN of all Departments
SELECT
	D.dept_name,
    SP.first_name,
    SP.last_name
FROM dept D
LEFT OUTER JOIN salesperson SP
ON D.dept_no = SP.dept_no
ORDER BY D.dept_name,SP.first_name,SP.last_name;

-- COUNT / MIN / MAX / SUM / AVG
SELECT
	COUNT(*),
    COUNT(post_code),
    MIN(sales_target),
    MAX(sales_target),
    SUM(sales_target),
    AVG(sales_target)
FROM salesperson;

-- Subtotal of single column
SELECT
	emp_no,
    COUNT(*) AS 'No of Sales',
    MIN(order_value),
    MAX(order_value),
    SUM(order_value),
    AVG(order_value)
FROM sale
GROUP BY emp_no; 

-- Subtotal of multiple columns
SELECT
	company_no,
    emp_no,
    COUNT(*) AS 'No of Sales',
    MIN(order_value),
    MAX(order_value),
    SUM(order_value),
    AVG(order_value)
FROM sale
GROUP BY company_no,emp_no; 

-- Subtotal of multiple tables and columns
SELECT
	SP.dept_no,
    S.emp_no,
    COUNT(*) AS 'No of Sales',
    MIN(S.order_value),
    MAX(S.order_value),
    SUM(S.order_value),
    AVG(S.order_value)
FROM salesperson SP
JOIN sale S
ON SP.emp_no = S.emp_no
GROUP BY SP.dept_no,S.emp_no;

-- Subtotal Filter Input
SELECT
	SP.dept_no,
    S.emp_no,
    COUNT(*) AS 'No of Sales',
    SUM(S.order_value)
FROM salesperson SP
JOIN sale S
ON SP.emp_no = S.emp_no
WHERE company_no = 3000
GROUP BY SP.dept_no,S.emp_no;

-- Filter Results
SELECT
	emp_no,
    SUM(order_value)
FROM sale
GROUP BY emp_no
HAVING SUM(order_value) > 10; 

-- Sorting Results
SELECT
	emp_no,
    SUM(order_value)
FROM sale
GROUP BY emp_no
HAVING SUM(order_value) > 10
ORDER BY SUM(order_value) DESC; 



