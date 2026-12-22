
-- Module End Assignment 3
-- E-Learning Platform Purchases
-- Resubmission Version

CREATE DATABASE IF NOT EXISTS elearning_db;

-- Select the database
USE elearning_db;

-- Check the selected database
SELECT DATABASE();

-- Step 1.1: Reset existing tables for a fresh run

DROP TABLE IF EXISTS purchases;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS learners;

-- Step 2: Create Learners Table

CREATE TABLE learners (
    learner_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    country VARCHAR(50)
);

-- Check table structure
DESCRIBE learners;


-- Step 3: Create Courses Table

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10,2)
);

-- Check table structure
DESCRIBE courses;

-- Step 4: Create Purchases Table

CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY,
    learner_id INT,
    course_id INT,
    quantity INT,
    purchase_date DATE,

    FOREIGN KEY (learner_id)
    REFERENCES learners(learner_id),

    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);

-- Check table structure
DESCRIBE purchases;


-- Step 5.1: Insert Learners Data

INSERT INTO learners
(learner_id, full_name, country)
VALUES
(1, 'Arun Kumar', 'India'),
(2, 'John Smith', 'USA'),
(3, 'David Lee', 'Singapore'),
(4, 'Priya Sharma', 'India'),
(5, 'Michael Brown', 'UK');

-- Display all learners
SELECT * FROM learners;


-- Step 5.2: Insert Courses Data

INSERT INTO courses
(course_id, course_name, category, unit_price)
VALUES
(101, 'Python Programming', 'Programming', 4999.00),
(102, 'Data Analytics', 'Data Science', 5999.00),
(103, 'Web Development', 'Programming', 3999.00),
(104, 'Power BI Masterclass', 'Data Science', 2999.00),
(105, 'Digital Marketing', 'Marketing', 1999.00);

-- Display all courses
SELECT * FROM courses;


-- Step 5.3: Insert Purchases Data

INSERT INTO purchases
(purchase_id, learner_id, course_id, quantity, purchase_date)
VALUES
(1, 1, 101, 2, '2026-01-10'),
(2, 1, 102, 1, '2026-01-12'),
(3, 2, 101, 3, '2026-01-15'),
(4, 2, 103, 1, '2026-01-18'),
(5, 3, 102, 2, '2026-01-20'),
(6, 4, 104, 1, '2026-01-22'),
(7, 4, 103, 1, '2026-01-25'),
(8, 5, 101, 1, '2026-01-28');

-- Display all purchases
SELECT * FROM purchases;


-- Step 6.1: INNER JOIN

SELECT
    l.learner_id,
    l.full_name AS learner_name,
    l.country,
    c.course_name,
    c.category,
    p.quantity,
    FORMAT(p.quantity * c.unit_price, 2) AS total_amount,
    p.purchase_date

FROM learners l

INNER JOIN purchases p
    ON l.learner_id = p.learner_id

INNER JOIN courses c
    ON p.course_id = c.course_id

ORDER BY (p.quantity * c.unit_price) DESC;


-- Step 6.2: LEFT JOIN

SELECT
    l.learner_id,
    l.full_name AS learner_name,
    l.country,
    c.course_name,
    c.category,
    p.quantity,
    FORMAT(p.quantity * c.unit_price, 2) AS total_amount,
    p.purchase_date

FROM courses c

LEFT JOIN purchases p
    ON c.course_id = p.course_id

LEFT JOIN learners l
    ON p.learner_id = l.learner_id

ORDER BY c.course_id;

-- Step 6.3: RIGHT JOIN
-- Resubmission: Reviewed and improved query
-- Displays all learners, including those without purchases


SELECT
    l.learner_id,
    l.full_name AS learner_name,
    l.country,
    c.course_name,
    c.category,
    p.quantity,
    FORMAT(COALESCE(p.quantity * c.unit_price, 0), 2) AS total_amount,
    p.purchase_date

FROM purchases p

RIGHT JOIN learners l
    ON p.learner_id = l.learner_id

LEFT JOIN courses c
    ON p.course_id = c.course_id

ORDER BY
    l.learner_id,
    p.purchase_date;

-- Step 7.1: Q1 - Total Spending by Each Learner
-- Resubmission: Corrected Query Using LEFT JOIN
-- Includes all learners, even those with no purchases

SELECT
    l.learner_id,
    l.full_name AS learner_name,
    l.country,

    FORMAT(
        COALESCE(SUM(p.quantity * c.unit_price), 0), 2
    ) AS total_spent

FROM learners l

LEFT JOIN purchases p
    ON l.learner_id = p.learner_id

LEFT JOIN courses c
    ON p.course_id = c.course_id

GROUP BY
    l.learner_id,
    l.full_name,
    l.country

ORDER BY
    COALESCE(SUM(p.quantity * c.unit_price), 0) DESC;

-- Step 7.2: Q2 - Top 3 Courses by Total Quantity Sold
-- Resubmission: Reviewed and verified query

SELECT
    c.course_id,
    c.course_name,
    SUM(p.quantity) AS total_quantity_sold

FROM courses c

INNER JOIN purchases p
    ON c.course_id = p.course_id

GROUP BY
    c.course_id,
    c.course_name

ORDER BY
    total_quantity_sold DESC

LIMIT 3;


-- Step 7.3: Q3 - Category-wise Revenue
-- and Number of Unique Learners
-- Resubmission: Reviewed and verified query


SELECT
    c.category,

    FORMAT(
        COALESCE(SUM(p.quantity * c.unit_price), 0), 2
    ) AS total_revenue,

    COUNT(DISTINCT p.learner_id) AS unique_learners

FROM courses c

LEFT JOIN purchases p
    ON c.course_id = p.course_id

GROUP BY
    c.category

ORDER BY
    SUM(p.quantity * c.unit_price) DESC;




-- Step 7.4: Q4 - Learners Who Purchased
-- Courses from More Than One Category
-- Resubmission: Reviewed and verified query


SELECT
    l.learner_id,
    l.full_name AS learner_name,
    l.country,
    COUNT(DISTINCT c.category) AS total_categories

FROM learners l

INNER JOIN purchases p
    ON l.learner_id = p.learner_id

INNER JOIN courses c
    ON p.course_id = c.course_id

GROUP BY
    l.learner_id,
    l.full_name,
    l.country

HAVING
    COUNT(DISTINCT c.category) > 1

ORDER BY
    total_categories DESC;


-- Step 7.5: Q5 - Courses Never Purchased
-- Resubmission: Reviewed and verified query


SELECT
    c.course_id,
    c.course_name,
    c.category,
    c.unit_price

FROM courses c

LEFT JOIN purchases p
    ON c.course_id = p.course_id

WHERE
    p.purchase_id IS NULL

ORDER BY
    c.course_id;



-- Step 8.1: Q6 - Learners Whose Total Spending
-- Is Above Average Learner Spending
-- Resubmission: Corrected Query

SELECT
    learner_totals.learner_id,
    learner_totals.learner_name,
    learner_totals.country,
    learner_totals.total_spent

FROM
(
    SELECT
        l.learner_id,
        l.full_name AS learner_name,
        l.country,
        SUM(p.quantity * c.unit_price) AS total_spent

    FROM learners l

    INNER JOIN purchases p
        ON l.learner_id = p.learner_id

    INNER JOIN courses c
        ON p.course_id = c.course_id

    GROUP BY
        l.learner_id,
        l.full_name,
        l.country

) AS learner_totals

WHERE learner_totals.total_spent >
(
    SELECT AVG(total_spent)
    FROM
    (
        SELECT
            SUM(p2.quantity * c2.unit_price) AS total_spent

        FROM learners l2

        INNER JOIN purchases p2
            ON l2.learner_id = p2.learner_id

        INNER JOIN courses c2
            ON p2.course_id = c2.course_id

        GROUP BY l2.learner_id
    ) AS average_spending
)

ORDER BY learner_totals.total_spent DESC;

-- Add Beginner category for Q7

UPDATE courses
SET category = 'Beginner'
WHERE course_id = 105;

-- Step 8.2: Q7 - Courses Priced Higher Than Any Beginner Course

SELECT
    course_id,
    course_name,
    category,
    unit_price
FROM courses
WHERE unit_price > ANY (
    SELECT unit_price
    FROM courses
    WHERE category = 'Beginner'
)
ORDER BY unit_price DESC;


-- Step 8.3: Q8 - Learners Who Spent More Than
-- The Average Spending in Their Country

SELECT
    learner_totals.learner_id,
    learner_totals.learner_name,
    learner_totals.country,
    learner_totals.total_spent
FROM
(
    SELECT
        l.learner_id,
        l.full_name AS learner_name,
        l.country,
        SUM(p.quantity * c.unit_price) AS total_spent
    FROM learners l
    INNER JOIN purchases p
        ON l.learner_id = p.learner_id
    INNER JOIN courses c
        ON p.course_id = c.course_id
    GROUP BY
        l.learner_id,
        l.full_name,
        l.country
) AS learner_totals
WHERE learner_totals.total_spent >
(
    SELECT AVG(country_totals.total_spent)
    FROM
    (
        SELECT
            l2.learner_id,
            SUM(p2.quantity * c2.unit_price) AS total_spent
        FROM learners l2
        INNER JOIN purchases p2
            ON l2.learner_id = p2.learner_id
        INNER JOIN courses c2
            ON p2.course_id = c2.course_id
        WHERE l2.country = learner_totals.country
        GROUP BY l2.learner_id
    ) AS country_totals
)
ORDER BY learner_totals.country, learner_totals.total_spent DESC;



-- Step 8.4: Q9 - Learners Whose Total Spending Is Above 10000
-- Using Common Table Expression (CTE)

WITH learner_spending AS (
    SELECT
        l.learner_id,
        l.full_name AS learner_name,
        l.country,
        SUM(p.quantity * c.unit_price) AS total_spent
    FROM learners l
    INNER JOIN purchases p
        ON l.learner_id = p.learner_id
    INNER JOIN courses c
        ON p.course_id = c.course_id
    GROUP BY
        l.learner_id,
        l.full_name,
        l.country
)

SELECT
    learner_id,
    learner_name,
    country,
    total_spent
FROM learner_spending
WHERE total_spent > 10000
ORDER BY total_spent DESC;



-- Step 8.5: Q10 - Classify Learners Based on Total Spending
-- Using CASE Statement

SELECT
    l.learner_id,
    l.full_name AS learner_name,
    l.country,
    SUM(p.quantity * c.unit_price) AS total_spent,

    CASE
        WHEN SUM(p.quantity * c.unit_price) >= 15000
            THEN 'High Spender'
        WHEN SUM(p.quantity * c.unit_price) >= 10000
            THEN 'Medium Spender'
        ELSE 'Low Spender'
    END AS spending_category

FROM learners l

INNER JOIN purchases p
    ON l.learner_id = p.learner_id

INNER JOIN courses c
    ON p.course_id = c.course_id

GROUP BY
    l.learner_id,
    l.full_name,
    l.country

ORDER BY total_spent DESC;


-- Step 8.6: Q11 - Handle NULL Values Using COALESCE
-- Display all courses, including courses with no purchases

SELECT
    c.course_id,
    c.course_name,
    c.category,
    c.unit_price,
    COALESCE(SUM(p.quantity), 0) AS total_quantity_sold,
    FORMAT(
        COALESCE(SUM(p.quantity * c.unit_price), 0),
        2
    ) AS total_revenue

FROM courses c

LEFT JOIN purchases p
    ON c.course_id = p.course_id

GROUP BY
    c.course_id,
    c.course_name,
    c.category,
    c.unit_price

ORDER BY c.course_id;

-- Step 8.7: Q12 - Create Category Performance View

CREATE OR REPLACE VIEW category_performance_view AS

SELECT
    c.category,
    COUNT(DISTINCT c.course_id) AS total_courses,
    COALESCE(SUM(p.quantity), 0) AS total_quantity_sold,
    COUNT(DISTINCT p.learner_id) AS unique_learners,
    FORMAT(
        COALESCE(SUM(p.quantity * c.unit_price), 0),
        2
    ) AS total_revenue

FROM courses c

LEFT JOIN purchases p
    ON c.course_id = p.course_id

GROUP BY c.category;


-- Display the View

SELECT *
FROM category_performance_view;




















