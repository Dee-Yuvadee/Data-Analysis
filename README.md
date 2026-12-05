# Introduction
Dive into the data job market! Focusing on Data Analyst roles, this project explore top-paying jobs, in-demand skills and where high demand meets high salary in data analytics.

SQL queries? Check them out here: [sql_project folder](/sql_project)
# Background
Driven by a quest to nevigate the data analyst job market more effectively, this project was born from a desire to pin point top-paid and in-demand skills, streamlining others work to find optimal jobs.

Data hails from my sql data analysis. Its packed with insights on job titles, salary, job locations and skills on demands.

### The questions I wanted to answer through my queries were:
1. What are the top paying data analyst jobs?
2. What skills are required for these top-paying jobs?
3. What skillls are most in demand for data analysts?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn?
# Tools I Used
For my deep dive into data analyst job market, I harnessed the power of several key tools;

- **SQL**: The back bone of my analysis, allowing me to query the database and unearth critical insights.
- **PostgreSQL**: The choosen database management system, ideal for handling the job posting data.
- **Visual Studio Code**: My go-to for database management and executin SQL queries.
- **Git & GitHub**: Essential for version control and sharing my SQL scripts and analyst, ensuring collaboration and project tracking. 
# The Analysis
Each query of this project aimed at investigating specific aspect of the data analyst market. Here is how I approached each question:
### 1. Top Paying Data Analyst Jobs
To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location focusing on remote jobs. This query highlights the high paying opportunities in the field.
```sql
SELECT 
    job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date,
    name AS company_name
FROM
    job_postings_fact
LEFT JOIN company_dim
ON job_postings_fact.company_id = company_dim.company_id
WHERE --gathering narrowing down info as role and location
    job_title_short = 'Data Analyst' AND
    job_location = 'Anywhere' AND
    salary_year_avg IS NOT NULL
ORDER BY 
    salary_year_avg DESC
```
Here's the breakdown of the top data analyst jobs in 2023:
- **Wide Salary Range:** Top 10 paying data analyst roles span from $184,000 to $650,000, indicating significant salary potential in the field.
- **Diverse Employees:** Companies like SmartAsset, Meta, and AT&T are among those offering high salaçies, showing a broad interest across different industries.
- **Job Title Variety:** There's a high diversity in job titles, from Data Analyst to Director of Analytics, reflecting varied roles and specializations within data.

![Top Paying Roles](assets/Top%20Paying%20Roles.png) 
*Bar graph virtualization salary for top 10 payig roles for Data Analyst; ChatGPT generated this graph from my SQL query results*

# What I Learned
Throughout this adventure, I've turbocharged my SQL toolkit with some serious firepower:
- **Complex Query Crafting:** Mastered the art
of advanced SOL, merging tables like a pro and wielding WITH clauses for ninja-level temp table maneuvers.
- **Data Aggregation:** Got cozy with GROUP BY and turned aggregate functions like COUNT) and AVG () into my data-summarizing sidekicks.
- **Analytical Wizardry:**  Leveled up my real-world puzzle-solving skills, turning questions into actionable, insightful SOL queries.
# Conclusion
### Insights
1. **Top-Paying Data Analyst Jobs**: The highest-paying jobs for data analysts that allow remote work offer a wide range of salaries, the highest at $650,000.
2. **Skills for Top-Paying Jobs**: High-paying data analyst jobs require advanced proficiency in SOL, suggesting it's a critical skill for earning a top salary.
3. **Most In-Demand Skills**: SQL is also the most demanded skill in the data analyst job market, thus making it essential for job seekers.
4. **Skills with Higher Salaries**: Specialized skills, such as SW and Solidity, are associated with the highest average salaries, indicating a premium on niche expertise.
5. **Optimal Skills for Job Market Value**: SQL leads in demand and offers for a high average salary, positioning it as one of the most optimal skills for data analysts to learn to maximize their market value.

### Closing Thoughts
This project enhanced my SQL skills and provided valuable insights into the data analyst job market. The findings from the analysis serve as a guide to prioritizing skill development and job search efforts. Aspiring data analysts can better position themselves in a competitive job market by focusing on high-demand, high-salary skills. This exploration highlights the importance of continuous learning and adaptation to emerging trends in the field of data analytics.