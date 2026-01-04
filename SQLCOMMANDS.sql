CREATE TABLE employess (
  emp_id INT PRIMARY KEY,
  full_name VARCHAR(50)NOT NULL,
  department VARCHAR(50),
  salary DECIMAL(10, 2)NOT NULL
);

INSERT INTO
  employess (emp_id, full_name, department, salary)
VALUES
  (1, 'AMRUTH L', 'DESIGN', 150000.00),
  (2, 'AMRUTH L', 'DESIGN', 120000.00),
  (3, 'AMRUTH L', 'DESIGN', 50000.00),
  (4, 'BHOOMI', 'DEVELOPMENT', 2000.00),
  (5, 'BHOOMI', 'DEVELOPMENT', 20000.00),
  (6, 'BHOOMI', 'DEVELOPMENT', 200000.00),
  (7, 'PRAJ', 'BACKEND', 25000.00),
  (8, 'PRAJ', 'BACKEND', 25000.00),
  (9, 'PRAJ', 'BACKEND', 25000.00),
  (10, 'BARATH', 'MECHANIC', 1000.00),
  (11, 'BARATH', 'MECHANIC', 10000.00);

SELECT * FROM employess; 

SELECT COUNT(*)FROM employess;

SELECT * FROM employess WHERE full_name = 'PRAJ';

SELECT full_name 
FROM employess 
WHERE full_name = 'PRAJ';

DELETE FROM employess WHERE emp_id = 10126;

SELECT full_name FROM employess WHERE full_name ='PRAJ' AND department = 'BACKEND'
 AND salary <26000.00;

SELECT * FROM employess WHERE department IN ('DESIGN','BACKEND');

SELECT * FROBM employess ORDER BY salary DESC;
SELECT * FROM employess ORDER BY salary ASC;

  SELECT * FROM employess WHERE full_name LIKE 'B%';


SELECT AVG(salary) FROM employess;

SELECT SUM(salary) FROM employess WHERE department='DESIGN';
SELECT SUM(salary) FROM employess WHERE department='MECHANIC';


SELECT department, COUNT(emp_id) FROM employess GROUP BY department;



UPDATE employess SET salary= 26000.00 WHERE full_name='BARATH' AND salary=1000.00;

SELECT * FROM employess;

SELECT emp_id,full_name,salary FROM employess WHERE full_name='BARATH';

*** used for altering the table **;

  ALTER TABLE employess ADD COLUMN age INT;
UPDATE employess SET age= 40 WHERE full_name='BARATH';
  SELECT * FROM employess;

  UPDATE employess SET age=30 WHERE department ='DEVELOPMENT'; 

UPDATE employess SET age = CASE
WHEN emp_id = 7 THEN 25 
WHEN emp_id =8 THEN 23
WHEN emp_id =9 THEN 26
ELSE 36  
END;


ALTER TABLE employess ADD COLUMN date INT;

ALTER TABLE employess DROP COLUMN date;

ALTER TABLE employess RENAME COLUMN full_name TO emplooyee_name;

  UPDATE employess SET emplooyee_name ='PRAJWAL' ,
  salary=salary+5000;
