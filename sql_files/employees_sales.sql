SELECT name, salary
FROM employees
WHERE salary >= 10000 AND department = 'sales'
ORDER BY salary DESC;