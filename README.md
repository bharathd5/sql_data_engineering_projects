# 📊 Data Engineer Job Market Analysis (SQL & DuckDB)

## 📌 Project Overview
This repository contains my hands-on SQL practice and exploratory data analysis (EDA) focused on the **Data Engineering job market**. Using **DuckDB** and a star-schema dataset (`data_jobs`), I analyzed job postings to uncover the most in-demand, highest-paying, and overall most optimal skills to learn.

---

## 🗂️ Database Schema
The analysis is built on a relational star schema consisting of one fact table and three dimension/bridge tables:
* **`job_postings_fact`**: Core job details including `job_id`, `job_title_short`, `job_country`, `job_location`, `job_work_from_home`, `salary_year_avg`, and `company_id`.
* **`company_dim`**: Company metadata (`company_id`, `name`).
* **`skills_dim`**: Master list of technical skills (`skill_id`, `skills`).
* **`skills_job_dim`**: Bridge table resolving the many-to-many relationship between `job_postings_fact` and `skills_dim`.

---

## 🔍 Key Analytical Questions & Findings

### 1. Top 10 Most In-Demand Skills (India)
* **Goal**: Identify the most frequently requested technical skills for Data Engineer roles in India.
* **Findings**: Core programming and cloud technologies dominate demand:

  | Rank | Skill | Job Postings |
  | :--- | :--- | :---: |
  | 1 | **SQL** | 29,221 |
  | 2 | **Python** | 28,776 |
  | 3 | **AWS** | 17,823 |
  | 4 | **Azure** | 14,143 |
  | 5 | **Spark** | 12,799 |
  | 6 | **Airflow** | 9,996 |
  | 7 | **Snowflake** | 8,639 |
  | 8 | **Databricks** | 8,183 |
  | 9 | **Java** | 7,267 |
  | 10 | **GCP** | 6,446 |

### 2. Highest-Paying Remote Skills
* **Goal**: Calculate the median annual salary (`MEDIAN(salary_year_avg)`) for remote Data Engineer postings.
* **Approach**: Filtered for skills with at least 100 job postings (`HAVING COUNT(sd.skills) >= 100`) to prevent low-sample outliers from skewing salary rankings.

### 3. Most Optimal Skills (Balancing Demand & Salary)
* **Goal**: Determine the highest-ROI skills to learn by combining market demand with median compensation.
* **Formula Used**:
  $$\text{Optimal Score} = \frac{\ln(\text{Demand Count}) \times \text{Median Salary}}{1,000,000}$$
  *(Using a natural log transformation ensures core, widely requested skills rank appropriately alongside high-paying niche tools.)*

---

## 🛠️ SQL & DuckDB Concepts Practiced
* **Relational Joins**: Implemented `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and `FULL OUTER JOIN` across fact and dimension tables to compare record matching and `NULL` handling.
* **Aggregations & Filtering**: Used `COUNT()`, `MEDIAN()`, `ROUND()`, `LN()`, `GROUP BY`, and post-aggregation filtering with `HAVING`.
* **Query Execution & Optimization**: Used `EXPLAIN` and `EXPLAIN ANALYZE` to inspect query execution plans and runtime performance.
* **Database Inspection & Export**: Explored catalog metadata via `information_schema.columns`, `information_schema.table_constraints`, `DESCRIBE`, `PRAGMA show_tables_expanded`, and exported data using `EXPORT DATABASE ... (FORMAT PARQUET)`.

---

## 📁 Repository Structure
* `01_top_demanded_skills.sql` – Query and execution output for top Data Engineer skills in India.
* `02_top_paying_skills.sql` – Median salary analysis for remote Data Engineer roles.
* `03_optimal_skills.sql` – Log-weighted scoring model combining salary and demand.
* `04_joins_practice.sql` – Side-by-side examples of `INNER`, `LEFT`, `RIGHT`, and `FULL OUTER` joins.
* `05_schema_exploration.sql` – DuckDB metadata inspection, `PRAGMA` commands, and Parquet export.
* `06_query_performance.sql` – Company posting aggregations analyzed with `EXPLAIN` and `EXPLAIN ANALYZE`.

---

## 🚀 How to Run
1. Install [DuckDB](https://duckdb.org) locally or via Python (`pip install duckdb`).
2. Load the `data_jobs` database containing the fact and dimension tables.
3. Run any `.sql` script directly in the DuckDB CLI:
   ```bash
   duckdb data_jobs.duckdb < 01_top_demanded_skills.sql
   ```
