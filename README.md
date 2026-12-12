# MySQL Module End Assignment
## Analyzing E-Learning Platform Purchases using MySQL

### Project Overview

This project focuses on analyzing an online learning platform's purchase data using MySQL. The objective is to understand learner purchasing behavior, course popularity, and category-wise revenue through SQL queries and relational database analysis.

### Project Objectives

- Design and create a relational database using MySQL.
- Create tables with Primary Key and Foreign Key constraints.
- Insert and manage sample data.
- Explore data using INNER JOIN, LEFT JOIN, and RIGHT JOIN.
- Perform analytical queries to identify business insights.
- Calculate learner spending and course revenue.

### Database Structure

Database Name: `elearning_db`

The project contains three tables:

| Table Name | Description |
|---|---|
| learners | Stores learner details and country information. |
| courses | Stores course names, categories, and prices. |
| purchases | Stores learner purchases, quantities, and purchase dates. |

### Dataset Overview

| Table | Records |
|---|---:|
| Learners | 5 |
| Courses | 5 |
| Purchases | 8 |
| **Total** | **18** |

### SQL Concepts Used

- CREATE DATABASE and CREATE TABLE
- INSERT INTO
- PRIMARY KEY and FOREIGN KEY
- SELECT and DESCRIBE
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- SUM() and COUNT()
- COUNT(DISTINCT)
- GROUP BY and HAVING
- ORDER BY and LIMIT
- FORMAT() and COALESCE()
- IS NULL

### Data Exploration Using Joins

The following SQL joins were used:

1. **INNER JOIN:** Combines matching learner, course, and purchase records.
2. **LEFT JOIN:** Displays all courses, including courses without purchases.
3. **RIGHT JOIN:** Displays all purchase records with their corresponding learner and course details.

### Analytical Queries (Q1–Q5)

| Query | Analysis |
|---|---|
| Q1 | Calculate each learner's total spending along with their country. |
| Q2 | Find the top 3 most purchased courses based on total quantity sold. |
| Q3 | Calculate category-wise total revenue and unique learners. |
| Q4 | Identify learners who purchased courses from more than one category. |
| Q5 | Identify courses that have not been purchased. |

### Key Insights

- John Smith recorded the highest total spending of 18,996.00.
- Python Programming was the most purchased course, with 6 units sold.
- Programming generated the highest category revenue of 37,992.00.
- Arun Kumar and Priya Sharma purchased courses from multiple categories.
- Digital Marketing was identified as a course with no purchases.

### Business Recommendations

- Focus marketing efforts on the Programming category.
- Continue promoting Python Programming due to its strong purchase performance.
- Introduce targeted promotional offers for Digital Marketing.
- Encourage learners to explore multiple course categories through course bundles.

### Project Deliverables

- `Module End Assignment.sql` – Complete SQL script containing database creation, table creation, sample data insertion, JOIN queries, and analytical queries.
- `MySQL_Module_End_Assignment_Summary_Report.pdf` – One-page summary report containing key insights and recommendations.

### Tools Used

- MySQL
- MySQL Workbench
- SQL

### Conclusion

This project demonstrates the use of MySQL for relational database management and data analysis. By applying SQL joins, aggregate functions, grouping, and filtering techniques, meaningful insights were derived about learner spending, course popularity, and category-wise revenue.

**Project Type:** Data Analytics – SQL Assignment

**Module:** Data Analytics – Module End Assignment 3
