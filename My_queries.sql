
A
SELECT salary
FROM (
  SELECT salary FROM employee  ORDER BY salary 
) s
ORDER BY salary
LIMIT 3;





B
SELECT MIN(salary)
FROM employee
WHERE salary > (SELECT MIN(salary) FROM employee);





C
SELECT
  open_branch_id,
  AVG(pending_balance)
FROM account
WHERE status = 'ACTIVE'
GROUP BY open_branch_id
HAVING AVG(pending_balance) < 4300;




D
-- This will skip first 2 value then will Show next 3 value. 
SELECT * FROM employee LIMIT  3 OFFSET 2;




E
SELECT COUNT(*) 
FROM (
  SELECT open_branch_id FROM account
  UNION                   
  SELECT 'HEAD'           
) b;