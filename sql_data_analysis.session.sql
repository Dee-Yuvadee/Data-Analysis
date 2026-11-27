-- SQL FOR DATA ANALYST --

select COUNT(*) FROM job_postings_fact;
select * FROM company_dim LIMIT 100;
DATE AND TIME ADD

select * from job_postings_fact LIMIT 100;

--DATE
SELECT '2029-05-13';
SELECT '2029-05-13'::DATE;
SELECT
 '2029-05-13'::DATE,
 '123'::INTEGER,
 'true'::BOOLEAN,
 '3.14'REAL;

SELECT
 job_title_short AS title,
 job_location AS location,
 job_posted_date AS date
FROM job_postings_fact
LIMIT 5;

--TIME ZONE  
SELECT * FROM job_postings_fact LIMIT 10;
SELECT
 job_title_short AS title,
 job_location AS location,
 job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST'  AS date_time
FROM job_postings_fact
LIMIT 5;

--EXTRACT
SELECT
 job_title_short AS title,
 job_location AS location,
 job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST',
 EXTRACT(MONTH FROM job_posted_date) AS date_month
FROM job_postings_fact
LIMIT 5;

SELECT
 job_title_short AS title,
 job_location AS location,
 job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST',
 EXTRACT(MONTH FROM job_posted_date) AS date_month,
 EXTRACT(YEAR FROM job_posted_date) AS date_year
FROM job_postings_fact
LIMIT 5;

SELECT
COUNT(job_id),
EXTRACT(MONTH FROM job_posted_date) AS month
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst' 
GROUP BY month;

SELECT
COUNT(job_id) AS job_posted_count,
EXTRACT(MONTH FROM job_posted_date) AS month
FROM job_postings_fact;
WHERE job_title_short = 'Data Analyst' 
GROUP BY month
ORDER BY job_posted_count DESC;

SELECT * FROM job_postings_fact LIMIT 10;

--Practice1 -Find avg yearly and hourly 
--after June 1, 2023 with job title short
--Write a query to find the average salary 
--both yearly ( salary_year_avg )and hourly 
--(salary_hour_avg) for job postings that were 
--posted after June 1, 2023. Group the 
--results by job schedule type.

SELECT job_title_short,
AVG(salary_year_avg) AS salary_year_avg,
AVG(salary_hour_avg) AS salary_hour_avg
FROM job_postings_fact
WHERE job_posted_date > '2023-06-01'
GROUP BY job_title_short
ORDER BY salary_year_avg DESC;

--Write a query to count the number 
--of job postings for each month in 2023, 
--adjusting the job_posted_date to be in 
--'America/New_York' time zone before extracting 
--(hint) the month. Assume the job_posted_date 
--is stored in UTC.Group by and order by the month.


SELECT COUNT(job_id) AS job_count,
EXTRACT(
    MONTH FROM (
        job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST'
        )) AS month
FROM job_postings_fact
WHERE job_posted_date >= '2023-01-01' --AND '2023-12-31'
  AND job_posted_date <= '2023-12-31'
GROUP BY month
ORDER BY month;

--Write a query to find companies 
--(include company name) that have posted jobs 
--offering health insurance, where these postings 
--were made in the second quarter of 2023. 
--Use date extraction to filter by quarter.

SELECT name FROM company_dim LIMIT 5;
SELECT * FROM job_postings_fact LIMIT 5;

SELECT name FROM company_dim AS c
INNER JOIN job_postings_fact AS j
    ON c.company_id = j.company_id
WHERE j.job_title LIKE '%health insurance%'
  AND EXTRACT(QUARTER FROM j.job_posted_date) = 2
  AND EXTRACT(YEAR FROM j.job_posted_date) = 2023;

SELECT * FROM job_postings_fact LIMIT 10;

SELECT * 
FROM job_postings_fact 
LIMIT 10;

SELECT * --Only extract month 1
FROM job_postings_fact 
WHERE EXTRACT(MONTH from job_posted_date) = 1
LIMIT 10;

--CREATE January jobs table
CREATE TABLE january_jobs AS
  SELECT *
  FROM job_postings_fact
  WHERE EXTRACT(MONTH FROM job_posted_date) = 1;

--CREATE Feb jobs table
CREATE TABLE february_jobs AS
  SELECT *
  FROM job_postings_fact
  WHERE EXTRACT(MONTH FROM job_posted_date) = 2;

--CREATE March jobs table
CREATE TABLE march_jobs AS
  SELECT *
  FROM job_postings_fact
  WHERE EXTRACT(MONTH FROM job_posted_date) = 3;

-- CASES
SELECT 
  job_title_short,
  job_location
FROM
  job_postings_fact;

/*
Label new columns as follow;
- 'Anywhere' jobs as 'Remote'
- 'Newyoek, NY' jobs as 'Local'
- Otherwise 'On site'
*/

SELECT 
  job_title_short,
  job_location,
  CASE
    WHEN job_location = 'Anywhere' THEN 'Remote'
    WHEN job_location = 'New York, NY' THEN 'Local'
    ELSE 'Onsite'
  END AS location_category
FROM
  job_postings_fact;

SELECT 
  COUNT(job_id) AS number_of_jobs,
  CASE
    WHEN job_location = 'Anywhere' THEN 'Remote'
    WHEN job_location = 'New York, NY' THEN 'Local'
    ELSE 'Onsite'
  END AS location_category
FROM
  job_postings_fact
GROUP BY location_category;

SELECT 
  COUNT(job_id) AS number_of_jobs,
  CASE
    WHEN job_location = 'Anywhere' THEN 'Remote'
    WHEN job_location = 'New York, NY' THEN 'Local'
    ELSE 'Onsite'
  END AS location_category
FROM
  job_postings_fact
WHERE job_title_short = 'Data Analyst'
GROUP BY location_category;

/*
CASE 
WHEN
THEN
ELSE
END

I want to categorize the salaries from each job posting. 
To see if it fits in my desired salary range.

Put salary into different buckets
Define what's a high, standard, or low salary with our own conditions
Why? It is easy to determine which job postings are worth looking at based on salary.
Bucketing is a common practice in data analysis when viewing categories.
I only want to look at data analyst roles
Order from highest to lowest
Solution:
Result:
*/

SELECT
    job_id,
    salary_year_avg,
    CASE
    WHEN salary_year_avg > 150000 THEN 'High'
    WHEN salary_year_avg BETWEEN 75000 
    AND 149000 THEN 'Standard'
    ELSE 'Low'
    END AS salary_category
FROM 
    job_postings_fact
WHERE 
    job_title_short = 'Data Analyst'
ORDER BY 
    salary_category;

/*Subqueries and Common Table Expressions (CTEs)
:Used for organizing and simplifying complex queries.

Helps break down the query into smaller, 
more manageable parts
When to use one over the other?
Subqueries are for simpler queries
CTEs are for more complex queries*/

SELECT *
FROM ( -- SubQuery starts here
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 1
)  AS janusry_jobs;
-- SubQuery ends here
-- CTEs 
WITH january_jobs AS ( --CTEs definition starts here
  SELECT *
  FROM job_postings_fact
  WHERE EXTRACT(MONTH FROM job_posted_date) = 1
  )--CTEs definition ednds here

SELECT *
FROM january_jobs;

/*Subquery - query within another query
It can be used in several places in the main query
Such as the SELECT, FROM, WHERE, or HAVING CLAUSES
It's executed first, and the results are passed to 
the outer query. It is used when you want to perform 
a calculation before the main query can 
complete its calculation*/

SELECT 
  company_id,
  job_no_degree_mention
FROM
  job_postings_fact
WHERE
  job_no_degree_mention = true

SELECT name AS company_name
FROM company_dim
WHERE company_id IN ( --SubQuery starts
  SELECT 
  company_id
FROM
  job_postings_fact
WHERE
  job_no_degree_mention = true
); -- SubQuery ends

/* Find the companies that have the most job openings.
-Get the total number of job postings per company id
-Return the total number of jobs with the company name */

SELECT company_id, name AS company_name
FROM company_dim
WHERE company_id IN ( --SubQuery starts
  SELECT 
  company_id
FROM
  job_postings_fact
WHERE
  job_no_degree_mention = true
ORDER BY company_id
); -- SubQuery ends

SELECT company_id
FROM job_postings_fact

SELECT 
      company_id,
      COUNT(*)
FROM
      job_postings_fact
GROUP BY
      company_id

WITH company_job_count AS(
    SELECT 
          company_id,
          COUNT(*)
    FROM
          job_postings_fact
    GROUP BY
          company_id)
SELECT *
FROM company_job_count;
/* CTE definition expects another statement 
afterward, such as a SELECT*/

-- JOINS 
-- LEFT JOIN
--1
WITH company_job_count AS(
    SELECT 
          company_id,
          COUNT(*)
    FROM
          job_postings_fact
    GROUP BY
          company_id)
SELECT name
FROM company_dim
LEFT JOIN company_job_count 
ON company_job_count.company_id = company_dim.company_id 

--2
WITH company_job_count AS (
    SELECT 
          company_id,
          COUNT(*) AS total_job
    FROM
          job_postings_fact
    GROUP BY
          company_id)
SELECT company_dim.name AS company_name,
       company_job_count.total_job
FROM company_dim
LEFT JOIN company_job_count 
ON company_job_count.company_id = company_dim.company_id 
ORDER BY total_job DESC;

--Practice Problem
/*Find the count of the number of remote job postings per skill
Display the top 5 skills by their demand in remote jobs
Include skill ID, name, and count of postings requiring the skill*/
-- 1
SELECT
    job_id,
    skill_id
FROM
    skills_job_dim AS skills_to_job

-- 2 IINER JOIN 
SELECT
    job_postings.job_id,
    skill_id,
    job_postings.job_work_from_home
FROM
    skills_job_dim AS skills_to_job
INNER JOIN job_postings_fact AS job_postings
ON job_postings.job_id = skills_to_job.job_id
WHERE job_postings.job_work_from_home = True;
-- 3 take out what not needed
SELECT
    job_postings.job_id,
    skill_id
    --job_postings.job_work_from_home 
FROM
    skills_job_dim AS skills_to_job
INNER JOIN job_postings_fact AS job_postings
ON job_postings.job_id = skills_to_job.job_id
WHERE job_postings.job_work_from_home = True;

-- 4 skill count CTE was built
SELECT
    skill_id,
    COUNT(*) AS skill_count    
FROM
    skills_job_dim AS skills_to_job
INNER JOIN job_postings_fact AS job_postings
ON job_postings.job_id = skills_to_job.job_id
WHERE job_postings.job_work_from_home = True
GROUP BY 
    skill_id

-- 5
WITH remote_job_skills AS (
    SELECT
    skill_id,
    COUNT(*) AS skill_count    
FROM
    skills_job_dim AS skills_to_job
INNER JOIN 
    job_postings_fact AS job_postings
ON 
    job_postings.job_id = skills_to_job.job_id
WHERE 
    job_postings.job_work_from_home = True
GROUP BY 
    skill_id
)
SELECT *
FROM remote_job_skills;

-- 6
WITH remote_job_skills AS (
    SELECT
    skill_id,
    COUNT(*) AS skill_count    
FROM
    skills_job_dim AS skills_to_job
INNER JOIN 
    job_postings_fact AS job_postings
ON 
    job_postings.job_id = skills_to_job.job_id
WHERE 
    job_postings.job_work_from_home = True
GROUP BY 
    skill_id
)
SELECT 
    skills.skill_id,
    skills AS skill_name,
    skill_count
FROM remote_job_skills
INNER JOIN skills_dim AS skills 
ON skills.skill_id = remote_job_skills.skill_id 
ORDER BY skill_count DESC
LIMIT 5;

-- only on Data Analyst
WITH remote_job_skills AS (
    SELECT
    skill_id,
    COUNT(*) AS skill_count    
FROM
    skills_job_dim AS skills_to_job
INNER JOIN 
    job_postings_fact AS job_postings
ON 
    job_postings.job_id = skills_to_job.job_id
WHERE 
    job_postings.job_work_from_home = True
AND job_postings.job_title_short = 'Data Analyst'
GROUP BY 
    skill_id
)
SELECT 
    skills.skill_id,
    skills AS skill_name,
    skill_count
FROM remote_job_skills
INNER JOIN skills_dim AS skills 
ON skills.skill_id = remote_job_skills.skill_id 
ORDER BY skill_count DESC
LIMIT 5;

-- UNION --
/* UNION - combines results from two or more SELECT
- They need to have the same amount of columns, and the data type must match
SELECT column_name
FROM table_one
UNION - combine the two tables
SELECT column_name
FROM table_two;
- Gets rid of duplicate rows (unlike UNION ALL)
- All rows are unique  */

-- 1 Checking amount of columns and data type matching
SELECT * FROM january_jobs;
SELECT * FROM february_jobs;
SELECT * FROM march_jobs;

-- UNION SPECIFIC VALUES-- NO DUPLICATES - Specify columns from the tables 
SELECT
    job_id,
    company_id,
    job_title_short
FROM 
    january_jobs

UNION

SELECT
    job_id,
    company_id,
    job_title_short
FROM
    february_jobs

UNION

SELECT
    job_id,
    company_id,
    job_title_short
FROM
    march_jobs

-- UNION ALL - RTURN ALL INCLUDING DUPLICATES
-- Find ob postings from the firt quater that is greater than $70K
    -- 1. Combine job postings from the first quater - Jan-Mar
    -- 2. Gets job postings with average of $70K and greater

SELECT *
FROM january_jobs
UNION ALL
SELECT *
FROM february_jobs
UNION ALL
SELECT *
FROM march_jobs

-- SUB QUERY with Alias quarter1_job_postings
SELECT *
FROM (
    SELECT *
    FROM january_jobs
    UNION ALL
    SELECT *
    FROM february_jobs
    UNION ALL
    SELECT *
    FROM march_jobs
) AS quarter1_job_postings;

-- defining only main columns needed from quarter1_job_postings and only salary is greater than $70K
SELECT 
    quarter1_job_postings.job_location,
    quarter1_job_postings.job_via,
    quarter1_job_postings.salary_year_avg,
    quarter1_job_postings.job_posted_date::DATE
FROM (
    SELECT *
    FROM january_jobs
    UNION ALL
    SELECT *
    FROM february_jobs
    UNION ALL
    SELECT *
    FROM march_jobs
) AS quarter1_job_postings
WHERE 
    quarter1_job_postings.salary_year_avg >70000 AND
    quarter1_job_postings.job_title_short = 'Data Analyst' 
ORDER BY  
    quarter1_job_postings.salary_year_avg DESC

-- concising syntax
SELECT 
    job_title_short,
    job_location,
    job_via,
    salary_year_avg,
    job_posted_date::DATE
FROM (
    SELECT *
    FROM january_jobs
    UNION ALL
    SELECT *
    FROM february_jobs
    UNION ALL
    SELECT *
    FROM march_jobs
) AS quarter1_job_postings
WHERE 
    quarter1_job_postings.salary_year_avg >70000 AND
    quarter1_job_postings.job_title_short = 'Data Analyst' 
ORDER BY  
    quarter1_job_postings.salary_year_avg DESC