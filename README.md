# Employee Management System: SQL Analysis Project

Analysis of employee, department and attendance data using PostgreSQL.

## Tools
PostgreSQL, pgAdmin

## Project Files
| File | Purpose |
|------|---------|
| `create_table.sql` | Creates the departments, employees and attendance tables |
| `insert_query.sql` | Inserts the sample data |
| `Business_Problem_Solving.sql` | SQL queries for the six business questions |
| `Business_problem.docx` | Business problem statements |
| `SQL Queries, Output and Report.pdf` | Query outputs, insights and final conclusion |

## Business Questions
1. How many employees are in each department?
2. Salary allocated to each department
3. Present and absent days of each employee
4. Department-wise present and absentees
5. Employee with the highest pay
6. Finding absentees on a particular date

## Key Findings
- 6 employees across 4 departments
- Total payroll of 269,000, with IT and HR making up about 72%
- Overall attendance rate of 75%
- Highest paid employee: Meena Devi (60,000)
- HR and Sales had no absences

## SQL Concepts Used
JOIN, LEFT JOIN, GROUP BY, COUNT, SUM, CASE WHEN, ORDER BY, LIMIT, WHERE

## How to Run
1. Run `create_table.sql`
2. Run `insert_query.sql`
3. Run the queries in `Business_Problem_Solving.sql`

*Note: The data used is sample data created for learning purposes.*
