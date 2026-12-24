```sql
/*
===============================================================================
Stored Procedure: Bronze.load_bronze
===============================================================================
Purpose:
    This stored procedure loads raw data from CSV source files into the
    Bronze layer of the Data Warehouse.

Process:
    1. Truncates the existing data from Bronze tables.
    2. Loads fresh data from CSV files using BULK INSERT.
    3. Skips the header row in each CSV file.
    4. Displays the number of loaded records.
    5. Tracks the execution time for individual tables and the entire batch.
    6. Handles errors using TRY...CATCH.

Source Systems:
    - CRM (Customer Relationship Management)
    - ERP (Enterprise Resource Planning)

Note:
    This procedure performs a FULL LOAD. Existing data is removed before
    loading the latest data from the source files.

===============================================================================
*/

CREATE OR ALTER PROCEDURE Bronze.load_bronze AS
BEGIN

    -- Declare variables to track execution time.
    DECLARE
        @start_time DATETIME,
        @end_time DATETIME,
        @batch_start_time DATETIME,
        @batch_end_time DATETIME;

    BEGIN TRY

        -- Display the start of the Bronze layer loading process.
        PRINT '======================================================';
        PRINT 'Loading Data Into Bronze Layer';
        PRINT '======================================================';


        -- =====================================================
        -- Load CRM Source Files
        -- =====================================================

        PRINT '******************************************************';
        PRINT 'Loading Data From CRM Files';
        PRINT '******************************************************';


        -- -----------------------------------------------------
        -- 1. Load CRM Customer Information
        -- -----------------------------------------------------

        -- Capture the batch and individual table start time.
        SET @batch_start_time = GETDATE();
        SET @start_time = GETDATE();

        -- Remove existing records before performing a full load.
        PRINT '<< Truncating Table: Bronze.crm_cust_info >>';

        TRUNCATE TABLE Bronze.crm_cust_info;

        -- Load customer data from the CRM CSV source file.
        PRINT '<< Inserting Data Into Table: Bronze.crm_cust_info >>';

        BULK INSERT Bronze.crm_cust_info
        FROM 'C:\Users\MohanKumar\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,          -- Skip the CSV header row.
            FIELDTERMINATOR = ',', -- Separate fields using commas.
            TABLOCK                -- Apply a table-level lock during loading.
        );

        -- Display the total number of records loaded.
        SELECT COUNT(*) AS Total_Records
        FROM Bronze.crm_cust_info;

        -- Calculate and display the individual table loading duration.
        SET @end_time = GETDATE();

        PRINT '>> Load Duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR)
            + ' seconds';

        PRINT '>>>> +++++++++++++++++++++++++++++++++++';


        -- -----------------------------------------------------
        -- 2. Load CRM Product Information
        -- -----------------------------------------------------

        SET @start_time = GETDATE();

        PRINT '<< Truncating Table: Bronze.crm_prd_info >>';

        TRUNCATE TABLE Bronze.crm_prd_info;

        PRINT '<< Inserting Data Into Table: Bronze.crm_prd_info >>';

        BULK INSERT Bronze.crm_prd_info
        FROM 'C:\Users\MohanKumar\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SELECT COUNT(*) AS Total_Records
        FROM Bronze.crm_prd_info;

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR)
            + ' seconds';

        PRINT '>>>> +++++++++++++++++++++++++++++++++++';


        -- -----------------------------------------------------
        -- 3. Load CRM Sales Details
        -- -----------------------------------------------------

        SET @start_time = GETDATE();

        PRINT '<< Truncating Table: Bronze.crm_sales_details >>';

        TRUNCATE TABLE Bronze.crm_sales_details;

        PRINT '<< Inserting Data Into Table: Bronze.crm_sales_details >>';

        BULK INSERT Bronze.crm_sales_details
        FROM 'C:\Users\MohanKumar\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SELECT COUNT(*) AS Total_Records
        FROM Bronze.crm_sales_details;

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR)
            + ' seconds';

        PRINT '>>>> +++++++++++++++++++++++++++++++++++';


        -- =====================================================
        -- Load ERP Source Files
        -- =====================================================

        PRINT '******************************************************';
        PRINT 'Loading Data From ERP Files';
        PRINT '******************************************************';


        -- -----------------------------------------------------
        -- 4. Load ERP Customer Information
        -- -----------------------------------------------------

        SET @start_time = GETDATE();

        PRINT '<< Truncating Table: Bronze.erp_cust_az12 >>';

        TRUNCATE TABLE Bronze.erp_cust_az12;

        PRINT '<< Inserting Data Into Table: Bronze.erp_cust_az12 >>';

        BULK INSERT Bronze.erp_cust_az12
        FROM 'C:\Users\MohanKumar\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_erp\cust_az12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SELECT COUNT(*) AS Total_Records
        FROM Bronze.erp_cust_az12;

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR)
            + ' seconds';

        PRINT '>>>> +++++++++++++++++++++++++++++++++++';


        -- -----------------------------------------------------
        -- 5. Load ERP Location Information
        -- -----------------------------------------------------

        SET @start_time = GETDATE();

        PRINT '<< Truncating Table: Bronze.erp_loc_a101 >>';

        TRUNCATE TABLE Bronze.erp_loc_a101;

        PRINT '<< Inserting Data Into Table: Bronze.erp_loc_a101 >>';

        BULK INSERT Bronze.erp_loc_a101
        FROM 'C:\Users\MohanKumar\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_erp\loc_a101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SELECT COUNT(*) AS Total_Records
        FROM Bronze.erp_loc_a101;

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR)
            + ' seconds';

        PRINT '>>>> +++++++++++++++++++++++++++++++++++';


        -- -----------------------------------------------------
        -- 6. Load ERP Product Category Information
        -- -----------------------------------------------------

        SET @start_time = GETDATE();

        PRINT '<< Truncating Table: Bronze.erp_px_cat_g1v2 >>';

        TRUNCATE TABLE Bronze.erp_px_cat_g1v2;

        PRINT '<< Inserting Data Into Table: Bronze.erp_px_cat_g1v2 >>';

        BULK INSERT Bronze.erp_px_cat_g1v2
        FROM 'C:\Users\MohanKumar\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_erp\px_cat_g1v2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SELECT COUNT(*) AS Total_Records
        FROM Bronze.erp_px_cat_g1v2;

        SET @end_time = GETDATE();
        SET @batch_end_time = GETDATE();

        PRINT '>> Load Duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR)
            + ' seconds';


        -- =====================================================
        -- Bronze Layer Loading Summary
        -- =====================================================

        -- Calculate the total execution time for the entire batch.
        PRINT '>>>> +++++++++++++++++++++++++++++++++++';
        PRINT '----- Bronze Layer Loading Completed -----';

        PRINT 'Total Batch Duration: '
            + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR)
            + ' seconds';

        PRINT '>>>> +++++++++++++++++++++++++++++++++++';


    END TRY

    BEGIN CATCH

        -- =====================================================
        -- Error Handling
        -- =====================================================

        -- Capture and display error details if any operation fails.
        PRINT '******************************************************';
        PRINT 'Error Occurred While Loading Data Into Bronze Layer';

        PRINT 'Error Message: ' + ERROR_MESSAGE();

        PRINT 'Error Number: '
            + CAST(ERROR_NUMBER() AS NVARCHAR);

        PRINT 'Error State: '
            + CAST(ERROR_STATE() AS NVARCHAR);

        PRINT '******************************************************';

    END CATCH

END;
```
