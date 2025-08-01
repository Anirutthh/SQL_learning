-- WHERE CLAUSE

SELECT *
FROM employee_salary
WHERE first_name = 'Leslie'
;

SELECT *
FROM employee_salary 
WHERE salary > 50000;

SELECT *
FROM employee_demographics
WHERE gender = 'Female'
;

-- AND OR NOT


SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'
AND gender = 'male'
;

-- LIKE statement 
-- % and _

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'JER%'
;

SELECT *
FROM employee_demographics
WHERE first_name LIKE '%an%'
;


SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a_%'
;


