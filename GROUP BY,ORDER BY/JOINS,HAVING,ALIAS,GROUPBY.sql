-- GROUP BY 

FROM employee_demographics;
SELECT gender 


FROM employee_demographics
GROUP BY gender
;

SELECT gender , AVG(age)
FROM employee_demographics
GROUP BY gender
;

SELECT occupation, salary
FROM employee_salary
GROUP BY occupation,salary
;

SELECT occupation
FROM employee_salary
GROUP BY occupation
;


SELECT gender, 
       AVG(age), 
       MAX(age), 
       MIN(age), 
       COUNT(age)
FROM employee_demographics
GROUP BY gender;


-- order by (basically sorting)

SELECT *
FROM employee_demographics
ORDER BY first_name
; 

SELECT *
FROM employee_demographics
ORDER BY first_name DESC
;

SELECT *
FROM employee_demographics
ORDER BY gender, age
;

SELECT *
FROM employee_demographics
ORDER BY gender, age DESC
;

-- HAVING vs Where

SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40
; 


SELECT occupation, AVG(salary)
FROM employee_salary
WHERE occupation LIKE '%manager%'
GROUP BY occupation
HAVING AVG(salary) > 75000; 

-- limit

SELECT *
FROM employee_demographics
LIMIT 3;

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 3;

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 2,1;

-- Aliasing 


SELECT gender, AVG(age) AS avg_age
FROM employee_demographics
GROUP BY gender;
 

SELECT gender, AVG(age) AS avg_age
FROM employee_demographics
GROUP BY gender
HAVING avg_age > 40;

-- JOINS

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary; 
 
 SELECT *
FROM employee_demographics
INNER JOIN employee_Salary
;

SELECT *
FROM employee_demographics
INNER JOIN employee_Salary
ON employee_demographics.employee_id=employee_salary.employee_id
;
 
 
-- outer joins

SELECT dem.employee_id,age,occupation
FROM employee_demographics AS dem
INNER JOIN employee_Salary AS sal
ON dem.employee_id=sal.employee_id
;


SELECT *
FROM employee_demographics AS dem
RIGHT JOIN employee_Salary AS sal
ON dem.employee_id=sal.employee_id
;

-- Self Join

FROM employee_salary emp1
JOIN employee_salary emp2
  ON emp1.employee_id = emp2.employee_id
  ;



