/*
Q : What are the most in demand for data analyst?
- Join job postings to inner join table similar to query 2
- Identify the top 5 demand skills for data analyst
- Focus on all job postings
- Why? 
    - Retrives the top 5 skills with highest demands on the job market,
    - providing insights into the most valuable skills for job seekers
*/
SELECT
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_work_from_home = TRUE
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 5


/* SELF NOTE
SELECT *    1-- Join all tables needed first
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
LIMIT 5

SELECT      2-- Gathering and revised only what needed
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    job_work_from_home = TRUE
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 5

-- Extracting column only from table
SELECT 
    column_name
FROM 
    information_schema.columns
WHERE 
    table_name = 'job_postings_fact';
*/

