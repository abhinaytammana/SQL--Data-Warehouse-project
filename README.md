# SQL--Data-Warehouse-project
Building a modern Data Warehouse with SQL Server, including ETL processes, data modeling and analytics


# SQL Data Warehouse Project

This is a data warehouse I built in SQL Server, starting from 6 raw CSV files and ending with a star schema that's ready for reporting.

The data comes from two made-up business systems, a CRM and an ERP. Like most real data, it's messy: there are duplicates, inconsistent codes, dates stored as numbers, and sales figures that don't add up. Most of the work in this project was cleaning that up and joining the two systems together properly.

I followed [Data with Baraa's tutorial](https://youtu.be/9GVqKuTVANE) to learn the process, and wrote and documented everything myself along the way.

## Architecture

I used the Medallion approach, which splits the warehouse into three layers:

![Data Architecture](docs/data_architecture.png)

- **Bronze:** the raw data, loaded as-is from the CSVs with `BULK INSERT`
- **Silver:** the cleaned and standardised version of each table
- **Gold:** views modelled as a star schema, which is what you'd actually query or connect Power BI/Tableau to

Bronze and silver are both full reloads (truncate and insert), run from a stored procedure for each layer.

## What I had to clean

This was the part I learned the most from:

- duplicate customers, so I kept only the latest record using `ROW_NUMBER()`
- extra spaces in names, and codes like `M`/`F` and `S`/`M` turned into readable values
- product keys that had the category ID hidden inside them, which I split into two columns
- product end dates that came before the start dates, which I rebuilt using `LEAD()`
- order dates stored as integers like `20101229`, some of them invalid
- sales amounts that didn't equal quantity × price, so I recalculated them
- customer IDs that didn't match between CRM and ERP because of a `NAS` prefix and dashes

After each fix I ran a check query that should return no rows. Those checks are in the `tests/` folder.

## Data model

![Data Model](docs/data_model.png)

The gold layer has three views: `dim_customers`, `dim_products` and `fact_sales`. The fact table connects to the dimensions through surrogate keys. Every column is described in the [data catalog](docs/data_catalog.md).

## Repo structure

```
datasets/   the 6 source CSVs (CRM + ERP)
docs/       diagrams, data catalog, naming conventions, requirements
scripts/    init_database.sql, then bronze/, silver/ and gold/
tests/      data quality checks
```

## Running it

You'll need SQL Server Express and SSMS (both free).

1. Copy `datasets/` to `C:\sql\dwh_project\datasets\`, or change the file paths in `scripts/bronze/proc_load_bronze.sql`.
2. Run `scripts/init_database.sql`. Be careful: it drops the `DataWarehouse` database if it already exists.
3. Run the DDL and procedure scripts for bronze and silver, then:
   ```sql
   EXEC bronze.load_bronze;
   EXEC silver.load_silver;
   ```
4. Run `scripts/gold/ddl_gold.sql` to create the views.

## Next

My next step is the EDA and advanced analytics projects on top of this warehouse, looking at customer behaviour, product performance and sales trends.

## About me

I'm Abhi, an MSc Data Science graduate from the University of Greenwich, now looking for data analyst / BI roles in the UK. Feel free to reach out on [LinkedIn](ADD-YOUR-LINKEDIN-URL) or at abhinay.tammana.uk@gmail.com.

Project design and datasets by [Data with Baraa](https://github.com/DataWithBaraa/sql-data-warehouse-project) · MIT License
