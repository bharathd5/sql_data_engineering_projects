-- duckdb dw_marts.duckdb -c ".read build_dw_marts.sql"

-- Step1: DW - Create star schema tables

.read 2_create_tables_dw.sql

-- Step 2: DW - Load data from CSV files into tables

.read 3_load_schema_dw.sql