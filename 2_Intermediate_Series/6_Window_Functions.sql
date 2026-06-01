-- Window functions - are somewhat like a GROUP BY exceept they don't role up evrything into one row whwen grouping.
-- They allow for the investigation of a partition or group, but they each keep their unique rows in the output.
-- ROW_NUM, RANK, & DENSE_RANK
SELECT *
FROM employee_demographics;

-- GROUP BY
SELECT gender, AVG(salary) AS avg_salary
FROM employee_demographics AS dem
JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id
GROUP BY gender;

-- With a window function - For a straightforward window function, al that has to be done is to put OVER()
SELECT gender, AVG(salary) OVER(PARTITION BY gender) -- All that'll change is the AS. PARTICITION BY will seperate it out like GROUP BY.
FROM employee_demographics AS dem
JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id;
-- Looks ate the average salary of everybody unlike the latter, which rolls them up into gender.

SELECT dem.first_name, dem.last_name, gender, 
SUM(salary) OVER(PARTITION BY gender) -- Shows the sum of all the genders in each partitioned by column.
FROM employee_demographics AS dem
JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id;

-- Performing a rollin total - Rolling total starts at a specific value, and adds on value from subsequent rows based off of the partition.
SELECT dem.first_name, dem.last_name, gender,  sal.employee_id, salary,
SUM(salary) OVER(PARTITION BY gender ORDER BY dem.employee_id) AS rolling_total -- Shows the sum of all the genders in each partitioned by column.
FROM employee_demographics AS dem
JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id;

-- ROW_NUMBER (Row Number) - Gives each row a number 1, 2, 3, .... regardless of missimg values
-- Basically gives a row number based off what is being partitioned or ordered.
SELECT dem.employee_id, dem.first_name, dem.last_name, gender,  sal.employee_id, salary,
ROW_NUMBER() OVER() -- Row numbers won't be repeated when done like this.
FROM employee_demographics AS dem
JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id;

-- Can be repeated when partioned by like the gender
SELECT dem.employee_id, dem.first_name, dem.last_name, gender,  sal.employee_id, salary,
ROW_NUMBER() OVER(PARTITION BY gender ORDER BY salary DESC) -- ORDEY BY DESC used to rank from highest (salary) to lowest
FROM employee_demographics AS dem
JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id;

-- RANK - Gives it like an official rank
SELECT dem.employee_id, dem.first_name, dem.last_name, gender,  sal.employee_id, salary,
ROW_NUMBER() OVER(PARTITION BY gender ORDER BY salary DESC) AS row_num, -- ORDEY BY DESC used to rank from highest (salary) to lowest
RANK() OVER(PARTITION BY gender ORDER BY salary DESC) AS rank_num
FROM employee_demographics AS dem
JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id;
-- Rank number will have duplicate numbers if what is being ordered by (salary) has to numbers that the same. It will give it the same number, but the next number will not be the same numerically.
-- For example, if there are three rows with 50000 starting from the fifth row, their rank numbers will be 5, 5, 5, but the next rank number will 8 and not 6. The two trailing 5s have taken up the place for 6 and 7.

-- DENSE RANK - Gives it like an official rank
SELECT dem.employee_id, dem.first_name, dem.last_name, gender,  sal.employee_id, salary,
ROW_NUMBER() OVER(PARTITION BY gender ORDER BY salary DESC) AS row_num, -- ORDEY BY DESC used to rank from highest (salary) to lowest
RANK() OVER(PARTITION BY gender ORDER BY salary DESC) AS rank_num,
DENSE_RANK() OVER(PARTITION BY gender ORDER BY salary DESC) AS dense_rank_num
FROM employee_demographics AS dem
JOIN employee_salary AS sal
    ON dem.employee_id = sal.employee_id;
-- Dense Rank number will have duplicate numbers if what is being ordered by (salary) has numbers that the same. It will give it the same number, but the next number will be the same numerically unlike rank.
-- For example, if there are three rows with 50000 starting from the fifth row, their rank numbers will be 5, 5, 5, but the next rank number will 6.