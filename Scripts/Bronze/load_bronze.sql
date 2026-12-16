/*
-------------------------------------------------------------
 Script: proc_load_bronze.sql   (Bronze layer)
 Procedure: bronze.load_bronze   (Source CSVs → Bronze)
-------------------------------------------------------------
 What it does:
   Takes the 6 CSV files from the CRM and ERP folders and
   loads them into the bronze tables, exactly as they are.

 How it works:
   1. Empties each bronze table first (TRUNCATE), so running
      it twice doesn't create duplicate rows.
   2. Loads each file in one go with BULK INSERT, which is
      much faster than inserting row by row.
   3. Prints which table it's loading and how many seconds
      each one took, so I can see progress and spot slow loads.
   4. If something fails, the CATCH block prints the error
      message instead of the whole thing just stopping.

 Inputs / outputs:
   None. It takes no parameters and returns nothing. It
   just refreshes the bronze tables.

 How to run it:
   EXEC bronze.load_bronze;

 Remember:
   The file paths in BULK INSERT point to my datasets folder.
   If I move the CSVs, I have to update the 6 paths, or the
   load will fail with "cannot open file".

 Run order: init_database.sql → ddl_bronze.sql → this script
-------------------------------------------------------------
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME,@batch_start_time DATETIME,@batch_end_time DATETIME; 
	BEGIN TRY
		set @batch_start_time = GETDATE();
		PRINT'=================';
		PRINT'LOADING BRONZE LAYER';
		PRINT'=================';
	
		PRINT'-----------------';
		PRINT'LOADING CRM TABLES';
		PRINT'-----------------';

		SET @start_time = GETDATE();
		PRINT'>> TRUNCATING TABLE: bronze.crm_cust_info';
		TRUNCATE TABLE bronze.crm_cust_info;
		PRINT'>> INSERTING DATA INTO: bronze.crm_cust_info';
		BULK INSERT bronze.crm_cust_info 
		from 'C:\Users\ABHINAY\OneDrive - University of Greenwich\Desktop\data portfolio\SQL_Data_Warehouse_Project\sql-data-warehouse-project\01_datasets\source_crm\cust_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> LOAD DURATION: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time)as NVARCHAR) + 'seconds';
		PRINT'-----------------';

		SET @start_time = GETDATE();
		PRINT'>> TRUNCATING TABLE: bronze.crm_prd_info';
		TRUNCATE TABLE bronze.crm_prd_info;

		PRINT'>> INSERTING DATA INTO: bronze.crm_prd_info';
		BULK INSERT bronze.crm_prd_info 
		from 'C:\Users\ABHINAY\OneDrive - University of Greenwich\Desktop\data portfolio\SQL_Data_Warehouse_Project\sql-data-warehouse-project\01_datasets\source_crm\prd_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> LOAD DURATION: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time)as NVARCHAR) + 'seconds';
		PRINT'-----------------';


		SET @start_time = GETDATE();
		PRINT'>> TRUNCATING TABLE: bronze.crm_sales_details';
		TRUNCATE TABLE bronze.crm_sales_details;

		PRINT'>> INSERTING DATA INTO: bronze.crm_sales_details';
		BULK INSERT bronze.crm_sales_details
		from 'C:\Users\ABHINAY\OneDrive - University of Greenwich\Desktop\data portfolio\SQL_Data_Warehouse_Project\sql-data-warehouse-project\01_datasets\source_crm\sales_details.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> LOAD DURATION: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time)as NVARCHAR) + 'seconds';
		PRINT'-----------------';



		PRINT'-----------------';
		PRINT'LOADING ERP TABLES';
		PRINT'-----------------';

		SET @start_time = GETDATE();
		PRINT'>> TRUNCATING TABLE: bronze.erp_loc_a101';
		TRUNCATE TABLE bronze.erp_loc_a101;

		PRINT'>> INSERTING DATA INTO: bronze.erp_loc_a101';
		BULK INSERT bronze.erp_loc_a101
		from 'C:\Users\ABHINAY\OneDrive - University of Greenwich\Desktop\data portfolio\SQL_Data_Warehouse_Project\sql-data-warehouse-project\01_datasets\source_erp\loc_a101.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> LOAD DURATION: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time)as NVARCHAR) + 'seconds';
		PRINT'-----------------';



		SET @start_time = GETDATE();
		PRINT'>> TRUNCATING TABLE: bronze.erp_cust_az12';
		TRUNCATE TABLE bronze.erp_cust_az12;

		PRINT'>> INSERTING DATA INTO: bronze.erp_cust_az12';
		BULK INSERT bronze.erp_cust_az12
		from 'C:\Users\ABHINAY\OneDrive - University of Greenwich\Desktop\data portfolio\SQL_Data_Warehouse_Project\sql-data-warehouse-project\01_datasets\source_erp\cust_az12.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> LOAD DURATION: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time)as NVARCHAR) + 'seconds';
		PRINT'-----------------';


		SET @start_time = GETDATE();
		PRINT'>> TRUNCATING TABLE: bronze.erp_px_cat_g1v2';
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;

		PRINT'>> INSERTING DATA INTO: bronze.erp_px_cat_g1v2';
		BULK INSERT bronze.erp_px_cat_g1v2
		from 'C:\Users\ABHINAY\OneDrive - University of Greenwich\Desktop\data portfolio\SQL_Data_Warehouse_Project\sql-data-warehouse-project\01_datasets\source_erp\px_cat_g1v2.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> LOAD DURATION: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time)as NVARCHAR) + 'seconds';
		PRINT'-----------------';

		SET @batch_end_time = GETDATE();
		PRINT'============================';
		PRINT'LOADING BRONZE LAER IS COMPLETED';
		PRINT'>> TOTAL LOAD DURATION: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) as NVARCHAR) + 'seconds';
		PRINT'============================';
	END TRY
	BEGIN CATCH
	PRINT'=================';
	PRINT'ERROR OCCURED';
	PRINT'ERROR MESSAGE' + ERROR_MESSAGE();
	PRINT'ERROR MESSAGE' + CAST (ERROR_NUMBER() AS NVARCHAR);
	PRINT'ERROR MESSAGE' + CAST (ERROR_STATE() AS NVARCHAR);
	PRINT'=================';
	END CATCH
END
