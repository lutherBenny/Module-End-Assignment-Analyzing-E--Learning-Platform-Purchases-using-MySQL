# MySQL Module-End Assignment – E-Learning Platform Purchase Analysis

## Project Overview

This project analyzes an E-Learning Platform database using MySQL. The objective is to explore learner purchases, course popularity, category-wise revenue, and purchasing patterns using SQL queries.

The project uses relational database concepts, SQL joins, aggregate functions, filtering, and analytical queries to generate meaningful business insights.

## Database Overview

Database Name: `elearning_db`

The database contains three related tables:

| Table Name | Description | Records |
|---|---|---:|
| Learners | Stores learner details and country | 5 |
| Courses | Stores course names, categories, and prices | 5 |
| Purchases | Stores learner purchase details | 8 |

## SQL Concepts Applied

- Database and table creation
- Primary Keys and Foreign Keys
- INSERT INTO and SELECT
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- Aggregate Functions: `SUM()`, `COUNT()`
- `COUNT(DISTINCT)`
- `GROUP BY` and `HAVING`
- `ORDER BY` and `LIMIT`
- `COALESCE()` and `FORMAT()`
- NULL value filtering using `IS NULL`

## Assignment Queries

### JOIN Operations

1. **INNER JOIN:** Combines learner, purchase, and course details.
2. **LEFT JOIN:** Displays all courses, including courses without purchases.
3. **RIGHT JOIN:** Displays purchase and learner details.

### Analytical Queries

| Query | Analysis |
|---|---|
| Q1 | Calculate total spending by each learner |
| Q2 | Identify the top 3 courses by total quantity sold |
| Q3 | Calculate category-wise revenue and unique learners |
| Q4 | Identify learners purchasing from multiple categories |
| Q5 | Find courses that have never been purchased |

## Key Insights

- **Highest Spending Learner:** John Smith – 18,996.00
- **Second Highest Spending Learner:** Arun Kumar – 15,997.00
- **Most Purchased Course:** Python Programming – 6 units sold
- **Highest Revenue Category:** Programming – 37,992.00
- **Second Highest Revenue Category:** Data Science – 20,996.00
- **Cross-Category Purchases:** Arun Kumar and Priya Sharma purchased courses from two different categories.
- **Unpurchased Course:** Digital Marketing.

## Recommendations

- Prioritize marketing for Programming courses.
- Continue promoting Python Programming based on its purchase quantity.
- Review the Digital Marketing course and consider targeted promotions.
- Introduce course bundles to encourage learners to explore multiple categories.

## Project Files

```text
E-Learning-Platform-Purchases-Resubmission/
│
├── E-Learning-Platform-Purchases-Resubmission.sql
│
├── Updated_MySQL_Module_End_Summary_Report.pdf
│
└── README.md
```

## Tools Used

- MySQL
- MySQL Workbench
- GitHub

## Learning Outcomes

- Practiced relational database design.
- Gained experience with SQL JOIN operations.
- Applied aggregate functions and analytical queries.
- Analyzed learner spending and course performance.
- Converted database results into meaningful business insights.
