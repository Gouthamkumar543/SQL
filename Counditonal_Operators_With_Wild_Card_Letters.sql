USE HR;

SELECT * FROM employees;  #returned total 107 rows
SELECT * FROM departments; #27 rows
SELECT * FROM jobs; #19 rows
SELECT * FROM job_history; #10 rows
SELECT * FROM locations; #23 rows
SELECT * FROM countries; #25 rows
SELECT * FROM regions; #4 rows

SELECT employee_id, first_name, last_name, salary FROM employees;

SELECT employee_id, CONCAT(first_name," ", last_name) AS full_name FROM employees;

#CLAUSE --> SELECT , FROM AND OPERATORS ARE BELONGS TO CLAUSE
#OPERATORS ARE (<,>,<=,>=,=,"<> WE USE THIS AS NOT EQUAL. IN PY WE USE !=. THIS WILL ALSO WORK")
SELECT * FROM employees
WHERE salary > 10000;

SELECT * FROM employees
WHERE salary < 9000;

SELECT * FROM employees
WHERE salary <= 9000;

SELECT * FROM employees
WHERE salary >= 9000;

SELECT * FROM employees
WHERE salary = 9000;

SELECT * FROM employees
WHERE salary != 9000;

SELECT * FROM employees
WHERE salary <> 9000;

#SELECT BASED ON CATEGORICAL VALUES
SELECT * FROM employees
WHERE job_id = "it_prog";

SELECT * FROM employees
WHERE job_id != "it_prog";

#MULTIPLE COMDITION FILTERING
SELECT * FROM employees
WHERE job_id = "it_prog" 
AND salary > 5000;

SELECT * FROM employees
WHERE job_id = "it_prog"
AND salary > 5000
AND manager_id = 103;

#OR CONDITION
SELECT * FROM employees
WHERE job_id = "it_prog"
OR salary > 5000
OR manager_id = 103;

#BETWEEN 
SELECT * FROM employees
WHERE salary BETWEEN 6000 AND 9000;

#FIND THE NO. OF EMPLOYEES WHO BELONGS TO FI_ACCOUNT AND HAVE SALARY ABOVE 6300
SELECT * FROM employees
WHERE job_id = "fi_account"
AND salary > 6300;


# WILD CARD CHARACTERS --> PATTERN MATCHING
# LIKE --> OPERATOR
# % , _ --> WILD CARD CHAR
# % IS UDE FOR THE N WORDS/ LENGTH CAN BE INFINITE
# _ UNDERSCORE USED FOR SPECIFIC NUMBER OF LETTERS

SELECT * FROM employees WHERE first_name LIKE "a%";
SELECT * FROM employees WHERE first_name LIKE "a___";
SELECT * FROM employees WHERE first_name LIKE "%a";
SELECT * FROM employees WHERE first_name LIKE "a%a";
SELECT * FROM employees WHERE first_name LIKE "%a%";
SELECT * FROM employees WHERE first_name LIKE "_a%";
SELECT * FROM employees WHERE first_name LIKE "__a%";

# WILD CARD WITH OPERATORS
SELECT * FROM employees WHERE first_name LIKE "%a" AND last_name LIKE "k%";
SELECT * FROM employees WHERE first_name LIKE "a%" AND last_name LIKE "%l";

SELECT * FROM employees WHERE first_name LIKE "%a" OR last_name LIKE "k%";

SELECT * FROM employees WHERE first_name LIKE "a%" AND last_name LIKE "b___";


