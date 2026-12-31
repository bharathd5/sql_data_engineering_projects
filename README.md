# 📊 SQL Data Engineering Projects (DuckDB)

An end-to-end SQL portfolio built on real-world data job postings: **exploratory analysis**, a **star-schema data warehouse** with three **data marts**, and a set of **hands-on SQL lessons**.

![DuckDB](https://img.shields.io/badge/DuckDB-SQL-FFF000?logo=duckdb&logoColor=black)
![Model](https://img.shields.io/badge/Model-Star%20Schema-1f6feb)
![Data](https://img.shields.io/badge/Postings-1.6M-2ea44f)

---

## 📚 Table of Contents

1. [Dataset](#-dataset)
2. [Project 1: Exploratory Data Analysis](#-project-1-exploratory-data-analysis)
3. [Project 2: Data Warehouse and Mart Build](#️-project-2-data-warehouse-and-mart-build)
4. [SQL Lessons](#-sql-lessons)
5. [Visual Notes](#️-visual-notes)
6. [Repository Structure](#-repository-structure)
7. [How to Run](#-how-to-run)
8. [Known Limitations and Next Steps](#-known-limitations-and-next-steps)

---

## 🧾 Dataset

Job postings dated **January 2023 to June 2025**.

| Table | Type | Rows | Description |
| :--- | :--- | ---: | :--- |
| `job_postings_fact` | Fact | 1,615,930 | Title, location, posting date, salary and job flags |
| `company_dim` | Dimension | 215,940 | Company details |
| `skills_dim` | Dimension | 262 | Skill name and skill type |
| `skills_job_dim` | Bridge | 7,193,426 | Many-to-many link between jobs and skills |

![Data warehouse star schema](2_DW_Mart_Build/DW_creation_overview.png)

---

## 🔍 Project 1: Exploratory Data Analysis

📂 [`1_EDA/`](1_EDA) answers three questions about **Data Engineer** roles.

### 1.1 Most in-demand skills

📄 [`1_top_demanded_skill.sql`](1_EDA/1_top_demanded_skill.sql) joins fact, bridge and skill tables, counts postings per skill and keeps the top 10. The saved query filters on **India**. The results for remote roles are shown alongside for comparison.

| Rank | India | Postings | Remote (all countries) | Postings |
| :---: | :--- | ---: | :--- | ---: |
| 1 | SQL | 29,766 | SQL | 29,221 |
| 2 | Python | 27,049 | Python | 28,776 |
| 3 | AWS | 17,026 | AWS | 17,823 |
| 4 | Azure | 16,189 | Azure | 14,143 |
| 5 | Spark | 15,744 | Spark | 12,799 |
| 6 | Databricks | 9,186 | Airflow | 9,996 |
| 7 | Hadoop | 8,563 | Snowflake | 8,639 |
| 8 | Java | 8,552 | Databricks | 8,183 |
| 9 | Snowflake | 8,534 | Java | 7,267 |
| 10 | PySpark | 8,331 | GCP | 6,446 |

💡 **Takeaway:** SQL, Python, AWS, Azure and Spark are the top five in both views.

### 1.2 Highest-paying remote skills

📄 [`2_top_paying_skills.sql`](1_EDA/2_top_paying_skills.sql) computes `MEDIAN(salary_year_avg)` per skill for remote roles, keeping skills with at least 100 postings.

| Rank | Skill | Median salary (USD) | Remote postings |
| :---: | :--- | ---: | ---: |
| 1 | Rust | 210,000 | 232 |
| 2 | Golang | 184,000 | 912 |
| 2 | Terraform | 184,000 | 3,248 |
| 4 | Spring | 175,500 | 364 |
| 5 | Neo4j | 170,000 | 277 |
| 6 | GDPR | 169,616 | 582 |
| 7 | Zoom | 168,438 | 127 |
| 8 | GraphQL | 167,500 | 445 |
| 9 | Mongo | 162,250 | 265 |
| 10 | FastAPI | 157,500 | 204 |

> The posting count includes jobs without a listed salary. The median uses only jobs that have one.

### 1.3 Most optimal skills (demand and salary)

📄 [`3_most_optimal_skills.sql`](1_EDA/3_most_optimal_skills.sql) ranks remote skills with more than 10 salaried postings using:

$$\text{Optimal Score} = \frac{\ln(\text{Demand Count}) \times \text{Median Salary}}{1{,}000{,}000}$$

The natural log stops very common skills from swamping the score, while salary still counts.

| Rank | Skill | Median salary (USD) | Salaried postings | Score |
| :---: | :--- | ---: | ---: | ---: |
| 1 | Terraform | 184,000 | 193 | 0.97 |
| 2 | Python | 135,000 | 1,133 | 0.95 |
| 3 | SQL | 130,000 | 1,128 | 0.91 |
| 4 | AWS | 137,320 | 783 | 0.91 |
| 5 | Airflow | 150,000 | 386 | 0.89 |
| 6 | Spark | 140,000 | 503 | 0.87 |
| 7 | Kafka | 145,000 | 292 | 0.82 |
| 8 | Snowflake | 135,500 | 438 | 0.82 |
| 9 | Azure | 128,000 | 475 | 0.79 |
| 10 | Java | 135,000 | 303 | 0.77 |

💡 **Takeaway:** pair the foundations (SQL, Python, a cloud platform) with Terraform, Airflow and Spark.

---

## 🏗️ Project 2: Data Warehouse and Mart Build

📂 [`2_DW_Mart_Build/`](2_DW_Mart_Build) is a SQL ETL pipeline that loads CSV files from Google Cloud Storage into a warehouse, then builds marts for different uses.

![Project goals](2_DW_Mart_Build/DW_project_goal.png)

### Architecture

![Pipeline: cloud storage to warehouse, marts and serving tools](2_DW_Mart_Build/DW_project_scope_overview.png)

> The diagram shows the target design, including MotherDuck and BI tools. The scripts here cover loading, the warehouse and the marts, and can run on a local DuckDB file.

### Pipeline steps

[`build_marts.sql`](2_DW_Mart_Build/build_marts.sql) is the master script that runs all six steps in order.

| Step | Script | What it does |
| :---: | :--- | :--- |
| 1 | `2_create_tables_dw.sql` | Drops and recreates the four star-schema tables with primary and foreign keys |
| 2 | `3_load_schema_dw.sql` | Loads the CSVs with `read_csv`, then checks row counts and samples |
| 3 | `4_create_flat_mart.sql` | Builds the flat mart |
| 4 | `5_create_skills_mart.sql` | Builds the skills demand mart |
| 5 | `6_create_priority_mart.sql` | Builds the priority roles mart |
| 6 | `7_update_priority_mart.sql` | Applies changes incrementally with `MERGE` |

### 🧱 Flat mart (`flat_mart.job_postings`)

One row per job posting, with the company name and a nested list of skills (`skills_and_types`, built with `ARRAY_AGG` and `STRUCT_PACK`). Analysts can query it without writing joins.

### 📈 Skills mart (`skills_mart`)

A small star schema for tracking skill demand over time.

| Table | Rows | Grain |
| :--- | ---: | :--- |
| `dim_skills` | 262 | One row per skill |
| `dim_date_month` | 30 | One row per month, with quarter labels |
| `fact_skill_demand_monthly` | 52,520 | Skill × month × job title |

Measures: total, remote, health-insurance and no-degree-mention posting counts. All are additive, so they can be summed to quarters or years.

### 🎯 Priority mart (`priority_mart`)

A lookup table of roles to watch, plus a snapshot of matching jobs.

Step 6 promotes Data Engineer to priority 1, adds Data Scientist at level 3, and then uses `MERGE` to **update** changed priorities, **insert** new jobs and **delete** jobs no longer in the source.

| Role | Priority (1 = highest) | Jobs in snapshot |
| :--- | :---: | ---: |
| Data Engineer | 1 | 391,957 |
| Data Scientist | 3 | 331,002 |
| Software Engineer | 3 | 92,271 |
| Senior Data Engineer | 1 | 91,295 |

---

## 🎓 SQL Lessons

📂 [`Lessons/`](Lessons) records the practice work, in order.

| # | File | Topics covered |
| :---: | :--- | :--- |
| 1.9 | [VS Code intro](Lessons/1.9/1.9_VScode_intro.sql) | First test query |
| 1.10 | [Data modelling](Lessons/1.10/data_modelling.sql) | Table exploration, `information_schema`, `DESCRIBE`, `PRAGMA`, Parquet export |
| 1.11 | [Joins](Lessons/1.11/1.11_joins.sql) | `LEFT`, `RIGHT`, `INNER` and `FULL OUTER` joins |
| 1.12 | [Order of execution](Lessons/1.12/1.12_order_execution.sql) | `EXPLAIN`, `EXPLAIN ANALYZE`, `HAVING` (US companies with over 3,000 postings) |
| 1.21 | [DDL and DML, part 1](Lessons/1.21/1.21_DDL_DML_part1.sql) | Create databases, schemas and tables; `INSERT`, `UPDATE`, `ALTER` |
| 1.23 | [DDL and DML, part 2](Lessons/1.23/1.23_DDL_DML_part2.sql) | CTAS, views, temp tables, `DELETE`, `TRUNCATE` |
| 1.23 | [Subqueries and CTEs](Lessons/1.23/1.23_subquery_CTE.sql) | Subqueries in `SELECT`, `FROM`, `HAVING`; CTEs; `EXISTS` and `NOT EXISTS` |
| 1.24 | [Priority roles](Lessons/1.24/priority_roles.sql), [initial load](Lessons/1.24/priority_jobs_snapshot_initial.sql), [incremental load](Lessons/1.24/priority_jobs_snapshot.sql) | Snapshot tables and `MERGE INTO` (with the separate `UPDATE`/`INSERT`/`DELETE` version in comments) |
| 1.25 | [CASE expressions](Lessons/1.25/CASE_expressions.sql) | Bucketing, `NULL` handling, categorising titles, conditional aggregation |
| 1.26 | [Date functions](Lessons/1.26/DATE_functions.sql) | Casting, `EXTRACT`, `DATE_TRUNC` |
| 1.27 | [Set operators](Lessons/1.27/Set_operators.sql) | `UNION`, `INTERSECT`, `EXCEPT` and their `ALL` forms |
| 1.28 | [Text and NULL functions](Lessons/1.28/TEXT_NULL_function.sql) | String functions, `NULLIF`, `COALESCE` |
| 1.29 | [Window functions](Lessons/1.29/window_functions.sql) | `PARTITION BY`, `RANK`, `DENSE_RANK`, `ROW_NUMBER`, `LAG`, running averages |
| 1.30 | [Nested data types](Lessons/1.30/Nested_functions.sql) | Arrays, structs, maps, JSON, `UNNEST` |

### Practice database layout

The DDL/DML lessons build a `jobs_mart` database:

![jobs_mart database objects](database_schema/create_schema.png)

> In the current scripts, `priority_jobs_flat_view` is created in the `staging` schema rather than `main`.

---

## 🖼️ Visual Notes

Click a topic to expand it.

<details>
<summary><b>Data modelling and metadata</b></summary>

#### Entity relationship diagram

![Entity relationship diagram](Lessons/1.22_DML_notes/ER_diagram.png)

#### From source systems to analysis

![From source systems to analysis](Lessons/1.22_DML_notes/data_modelling_2.png)

#### information_schema

![information_schema](Lessons/1.22_DML_notes/information_scheme_.png)

</details>

<details>
<summary><b>Creating and changing data</b></summary>

#### INSERT, UPDATE, DELETE, MERGE

![INSERT, UPDATE, DELETE, MERGE](Lessons/1.22_DML_notes/dml_allcommands.png)

#### CTAS vs view vs temp table

![CTAS vs view vs temp table](Lessons/1.22_DML_notes/DML_queries.png)

#### DELETE vs TRUNCATE vs DROP

![DELETE vs TRUNCATE vs DROP](Lessons/1.22_DML_notes/DML_queries_2.png)

#### Source and target sync

![Source and target sync](Lessons/1.22_DML_notes/update_insert_delete.png)

#### CTAS vs MERGE

![CTAS vs MERGE](Lessons/1.22_DML_notes/CTAS_vs_Merge.png)

#### WHERE NOT EXISTS

![WHERE NOT EXISTS](Lessons/1.22_DML_notes/where_not_exists.png)

</details>

<details>
<summary><b>Querying and transforming</b></summary>

#### CASE expressions

![CASE expressions](Lessons/1.22_DML_notes/CASE_expressions.png)

#### NULLIF and COALESCE

![NULLIF and COALESCE](Lessons/1.22_DML_notes/NULL_functions.png)

#### Set operators

![Set operators](Lessons/1.22_DML_notes/SET_operator_all.png)

#### Window functions

![Window functions](Lessons/1.22_DML_notes/window_function_sql.png)

#### Nested data types

![Nested data types](Lessons/1.22_DML_notes/nested_data_types.png)

</details>

<details>
<summary><b>Git and collaboration</b></summary>

#### How Git works

![How Git works](Lessons/1.22_DML_notes/how_git_works.png)

#### Fast-forward and three-way merges

![Fast-forward and three-way merges](Lessons/1.22_DML_notes/git_merges.png)

#### Pull requests

![Pull requests](Lessons/1.22_DML_notes/pull_request_PR.png)

</details>

---

## 📁 Repository Structure

```text
sql_data_engineering_projects/
├── 1_EDA/                  # Three analysis queries
├── 2_DW_Mart_Build/        # Warehouse and mart pipeline, diagrams
├── Lessons/                # SQL lessons and visual notes
├── database_schema/        # jobs_mart diagram
├── exported_schema/        # Parquet export with schema.sql and load.sql
├── newjobs.duckdb
└── README.md
```

---

## 🚀 How to Run

**1. Install the [DuckDB CLI](https://duckdb.org).**

**2. Build the warehouse and marts** (needs internet access to download the CSVs):

```bash
cd 2_DW_Mart_Build
duckdb dw_marts.duckdb -c ".read build_marts.sql"
```

**3. Or load the dataset offline** from the Parquet export, from the repository root:

```bash
duckdb data_jobs.duckdb
```

```sql
.read exported_schema/schema.sql
.read exported_schema/load.sql
```

**4. Run the analysis** in the same session:

```sql
.read 1_EDA/1_top_demanded_skill.sql
```

The first query starts with `explain analyze`, which prints the query plan. Remove that line to see the result rows.

---

## 🧭 Known Limitations and Next Steps

- [ ] `1_top_demanded_skill.sql`: the header comment says remote, but the filter is India. The result saved in the file matches the remote filter.
- [ ] `4_create_flat_mart.sql`: the fact columns are selected twice, so the table gets duplicates such as `job_id_1`. Remove the second block.
- [ ] Lessons 1.11, 1.21 and 1.23 use `#` for comments, which local DuckDB rejects. Replace with `--`.
- [ ] `CREATE DATABASE` in lesson 1.21 is MotherDuck syntax. Locally, use `ATTACH 'jobs_mart.duckdb' AS jobs_mart;`.
- [ ] Lesson 1.28: add the missing semicolon after the `CONCAT` query. Its final query also prefers hourly pay over yearly pay, the reverse of lesson 1.25.
- [ ] Add data quality tests (duplicates, orphan keys, null checks) to the pipeline.
- [ ] Connect the marts to a BI tool such as Power BI or Tableau.

---

## 🛠️ Skills Demonstrated

`Star schema modelling` · `ETL with SQL` · `Data marts` · `Incremental loads (MERGE)` · `CTEs and subqueries` · `Window functions` · `Nested data types` · `Query plans` · `Git`

---

## 🙏 Acknowledgements

I learned the skills behind these projects from **Luke Barousse** ([@lukebarousse](https://github.com/lukebarousse)). Thank you, Luke, for teaching me SQL for data engineering.

- 💻 [GitHub](https://github.com/lukebarousse)
- ▶️ [YouTube](https://www.youtube.com/@LukeBarousse)