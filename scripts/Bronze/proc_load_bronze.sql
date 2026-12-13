create or alter procedure Bronze.load_bronze as
begin
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	print'---------------------------------';
	print'--------loading CRM_data---------';
	print'---------------------------------';
	
	SET @batch_start_time = GETDATE();

	BEGIN TRY
	

	SET @start_time = GETDATE();
	print'<<truncating the data>>';
	truncate table Bronze.crm_customer_info
	print'<<inserting the data from crm_customer_info>>';
	bulk insert Bronze.crm_customer_info
	from 'D:\sql\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
	with(
		firstrow = 2,
		fieldterminator = ',',
		tablock
	);
	SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';
	----------------------------------
	SET @start_time = GETDATE();
	print'<<truncating the data>>';
	truncate table Bronze.crm_prd_info
	print'<<inserting the data from crm_prd_info>>';
	bulk insert Bronze.crm_prd_info
	from 'D:\sql\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
	with(
		firstrow =2,
		fieldterminator = ',',
		tablock
	)
	SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';
	-----------------------------------------------------

	SET @start_time = GETDATE();
	print'<<truncating the data>>';
	truncate table Bronze.crm_sales_details
	print'<<inserting the data from crm_sales_details>>';
	bulk insert Bronze.crm_sales_details
	from 'D:\sql\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
	with(
		firstrow = 2,
		fieldterminator = ',',
		tablock
	)
	SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

	print'---------------------------------';
	print'--------loading ERP_data---------';
	print'---------------------------------';

	SET @start_time = GETDATE();
	print'<<truncating the data>>';
	TRUNCATE TABLE  Bronze.erp_cust_az12;

	SET DATEFORMAT dmy;
	print'<<inserting the data from erp_cust_az12>>';
	bulk insert Bronze.erp_cust_az12
	from'D:\sql\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
	with(
		firstrow = 2,
		fieldterminator = ',',
		tablock
	)
	SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

	--------------------------------------------------------

	SET @start_time = GETDATE();
	print'<<truncating the data>>';
	TRUNCATE TABLE  Bronze.erp_loc_a101;

	--SET DATEFORMAT dmy;
	print'<<inserting the data from erp_loc_a101>>';
	bulk insert Bronze.erp_loc_a101
	from'D:\sql\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
	with(
		firstrow = 2,
		fieldterminator = ',',
		tablock
	)
	SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';
	-------------------------------------------------------

	SET @start_time = GETDATE();
	print'<<truncating the data>>';
	TRUNCATE TABLE  Bronze.erp_px_cat_g1v2;

	--SET DATEFORMAT dmy;
	print'<<inserting the data from erp_px_cat_g1v2>>';
	bulk insert Bronze.erp_px_cat_g1v2
	from'D:\sql\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
	with(
		firstrow = 2,
		fieldterminator = ',',
		tablock
	)
	SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';
END TRY
    BEGIN CATCH
        PRINT '=========================================='
        PRINT 'ERROR OCCURRED DURING LOADING BRONZE LAYER'
        PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT 'Error Number: ' + CAST (ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error State: ' + CAST (ERROR_STATE() AS NVARCHAR);
        PRINT '=========================================='
    END CATCH

	SET @batch_end_time = GETDATE();
	PRINT '>> Load Duration_batch_time: ' + CAST(DATEDIFF(second, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';
END
