SELECT * FROM teachers;

SELECT last_name, school, salary FROM teachers;


-- Sorting data
SELECT * FROM teachers ORDER BY salary DESC;

-- Sorting multiple columns with ORDER BY
SELECT last_name, school, hire_date
FROM teachers
ORDER BY school ASC, hire_date DESC;

-- Using DISTINCT to Find Unique Values
SELECT DISTINCT school
FROM teachers
ORDER BY school;
