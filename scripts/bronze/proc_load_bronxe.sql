/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files. 
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.

Parameters:
    None. 
	  This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;
===============================================================================
*/




USE DataWarehouse;
GO

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN 
	-- declare the variables for time to calculate duration for each table load
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME; 
	BEGIN TRY

		SET @batch_start_time = GETDATE();
			--truncate the table before loading the data, otherwise it will create duplicate records in the table
			Truncate table bronze.crm_cust_info;

			SELECT '>> Inserting Data Into: bronze.crm_cust_info' AS Message;
			BULK INSERT bronze.crm_cust_info
					FROM '/var/opt/mssql/datasets/source_crm/cust_info.csv'
					WITH (
						FIRSTROW = 2,
						FIELDTERMINATOR = ',',
						TABLOCK
					);

		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';

		--after loading the data, we can check the data in the table
		-- Select * from bronze.crm_cust_info;

		--checking the number of records in the table
		-- select count(*) from bronze.crm_cust_info;

		--Note: i have put the csv files in the docker container , so path video s alg h yha .
		SET @start_time = GETDATE();
			TRUNCATE TABLE bronze.crm_prd_info;

					-- PRINT '>> Inserting Data Into: bronze.crm_prd_info';
					--swl server mgmt system m print chljata h yha sleect s info. messages dikhaige hum
					SELECT '>> Inserting Data Into: bronze.crm_prd_info' AS Message;
					BULK INSERT bronze.crm_prd_info
					FROM '/var/opt/mssql/datasets/source_crm/prd_info.csv'
					WITH (
						FIRSTROW = 2,
						FIELDTERMINATOR = ',',
						TABLOCK
					);

		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';


		SET @start_time = GETDATE();
			TRUNCATE TABLE bronze.crm_sales_details;
					SELECT '>> Inserting Data Into: bronze.crm_sales_details' AS Message;
					BULK INSERT bronze.crm_sales_details
					FROM '/var/opt/mssql/datasets/source_crm/sales_details.csv'
					WITH (
						FIRSTROW = 2,
						FIELDTERMINATOR = ',',
						TABLOCK
					);

		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';



		SET @start_time = GETDATE();
			TRUNCATE TABLE bronze.erp_loc_a101;
					SELECT '>> Inserting Data Into: bronze.erp_loc_a101' AS Message;
					BULK INSERT bronze.erp_loc_a101
					FROM '/var/opt/mssql/datasets/source_erp/loc_a101.csv'
					WITH (
						FIRSTROW = 2,
						FIELDTERMINATOR = ',',
						TABLOCK
					);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';


		SET @start_time = GETDATE();
			TRUNCATE TABLE bronze.erp_cust_az12;
					SELECT '>> Inserting Data Into: bronze.erp_cust_az12' AS Message;
					BULK INSERT bronze.erp_cust_az12
					FROM '/var/opt/mssql/datasets/source_erp/cust_az12.csv'
					WITH (
						FIRSTROW = 2,
						FIELDTERMINATOR = ',',
						TABLOCK
					);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';


		SET @start_time = GETDATE();
			TRUNCATE TABLE bronze.erp_px_cat_g1v2;
					SELECT '>> Inserting Data Into: bronze.erp_px_cat_g1v2' AS Message;
					BULK INSERT bronze.erp_px_cat_g1v2
					FROM '/var/opt/mssql/datasets/source_erp/px_cat_g1v2.csv'
					WITH (
						FIRSTROW = 2,
						FIELDTERMINATOR = ',',
						TABLOCK
					);

		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';

		END TRY
		BEGIN CATCH
		PRINT '=========================================='
			PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER'
			--in case error is a message, or code , 0r status we can print it using the below code
			PRINT 'Error Message' + ERROR_MESSAGE();
			PRINT 'Error Message' + CAST (ERROR_NUMBER() AS NVARCHAR);
			PRINT 'Error Message' + CAST (ERROR_STATE() AS NVARCHAR);
			PRINT '=========================================='
		END CATCH
END  