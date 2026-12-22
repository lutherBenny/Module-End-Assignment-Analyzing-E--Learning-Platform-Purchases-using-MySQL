# MySQL Module-End Assignment 3 – E-Learning Platform Purchases

## Project Overview

This project analyzes an E-Learning Platform database using MySQL. It explores learner spending, course popularity, category-wise revenue, purchase patterns, and course performance through SQL queries.

The project demonstrates practical SQL skills, including database creation, table relationships, joins, aggregate functions, subqueries, Common Table Expressions (CTEs), CASE statements, NULL handling, and views.

## Database Structure

The database name is `elearning_db`.

| Table | Description | Records |
|---|---|---:|
| learners | Learner details and country | 5 |
| courses | Course names, categories, and prices | 5 |
| purchases | Purchase quantities and dates | 8 |

### Table Relationships

- `learners.learner_id` → `purchases.learner_id`
- `courses.course_id` → `purchases.course_id`

## Assignment Tasks Completed

### 1. Database Setup
- Created the `elearning_db` database.
- Created Learners, Courses, and Purchases tables.
- Established primary key and foreign key relationships.
- Inserted sample records into all three tables.

### 2. Joins and Data Exploration
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- Combined learner, course, and purchase details.

### 3. Analytical Queries (Q1–Q5)
- Calculated total spending by each learner.
- Identified the top three courses by quantity sold.
- Calculated category-wise revenue and unique learners.
- Identified learners purchasing from multiple categories.
- Found courses that had never been purchased.

### 4. Advanced SQL Queries (Q6–Q12)
- Identified learners spending above the average.
- Found courses priced higher than beginner courses using `ANY`.
- Compared learner spending with the average spending in their country.
- Used a Common Table Expression (CTE) to identify learners spending above a specified amount.
- Classified learners into spending categories using a `CASE` statement.
- Handled NULL values using `COALESCE()`.
- Created and queried the `category_performance_view` SQL view.

## Key Findings

- **Highest-spending learner:** John Smith – 18,996.00
- **Second-highest spending:** Arun Kumar – 15,997.00
- **Most popular course:** Python Programming – 6 units sold
- **Highest-revenue category:** Programming – 37,992.00
- **Second-highest-revenue category:** Data Science – 20,996.00
- **Unpurchased course:** Digital Marketing
- **Total recorded purchase revenue:** 58,988.00

## SQL Concepts and Functions Used

- CREATE DATABASE and CREATE TABLE
- INSERT INTO and SELECT
- PRIMARY KEY and FOREIGN KEY
- DESCRIBE
- INNER JOIN, LEFT JOIN, RIGHT JOIN
- SUM(), AVG(), COUNT(), COUNT(DISTINCT)
- GROUP BY and HAVING
- ORDER BY and LIMIT
- Subqueries and ANY
- Common Table Expression (CTE)
- CASE statement
- COALESCE()
- CREATE OR REPLACE VIEW
- IS NULL

## Tools Used

- MySQL
- MySQL Workbench
- SQL

## Conclusion

This project demonstrates how MySQL can be used to analyze relational data and generate meaningful business insights. The analysis helps understand learner spending behaviour, course demand, and category-wise performance. These insights can support better course promotion and business decisions.

**Project:** E-Learning Platform Purchases  
**Assignment:** MySQL Module-End Assignment 3  
**Database:** `elearning_db`
