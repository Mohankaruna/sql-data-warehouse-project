```sql
/*
===============================================================================
Stored Procedure: Silver.load_silver
===============================================================================
Purpose:
    This stored procedure loads cleansed and transformed data from the
    Bronze layer into the Silver layer of the Data Warehouse.

Process:
    1. Truncates existing records from Silver tables.
    2. Extracts raw data from Bronze tables.
    3. Performs data cleansing and standardization.
    4. Handles duplicate records and invalid values.
    5. Inserts cleansed data into corresponding Silver tables.
    6. Tracks individual table loading time and total batch duration.
    7. Handles errors using TRY...CATCH.

Source Layer : Bronze
Target Layer : Silver

Note:
    This procedure performs a FULL LOAD of the Silver layer.

===============================================================================
*/

CREATE OR ALTER PROCEDURE Silver.load_silver AS
BEGIN

    -- Declare variables to track individual table and batch execution time.
    DECLARE
        @start_time DATETIME2,
        @end_time DATETIME2,
        @batch_start_time DATETIME2,
        @batch_end_time DATETIME2;

    BEGIN TRY

        -- Display the start of the Silver layer loading process.
        PRINT '======================================================';
        PRINT 'Loading Data Into Silver Layer';
        PRINT '======================================================';

        PRINT '******************************************************';
        PRINT 'Loading Data From CRM Tables';
        PRINT '******************************************************';

        -- Capture the start time of the entire Silver loading process.
        SET @batch_start_time = GETDATE();
        SET @start_time = GETDATE();


        -- =====================================================
        -- 1. CRM Customer Information
        -- =====================================================

        -- Remove existing records before loading cleansed customer data.
        PRINT '>> Truncating the existing table: Silver.crm_cust_info';

        TRUNCATE TABLE Silver.crm_cust_info;

        PRINT '>> Inserting data into table: Silver.crm_cust_info';

        -- Clean customer names, standardize marital status and gender,
        -- and retain only the latest record for each customer.
        INSERT INTO Silver.crm_cust_info
        (
            cst_id,
            cst_key,
            cst_firstname,
            cst_lastname,
            cst_marital_status,
            cst_gndr,
            cst_create_date
        )

        SELECT
            cst_id,
            cst_key,
            TRIM(cst_firstname) AS cst_firstname,
            TRIM(cst_lastname) AS cst_lastname,

            -- Standardize marital status into readable values.
            CASE
                WHEN UPPER(TRIM(cst_marital_status)) = 'M' THEN 'Married'
                WHEN UPPER(TRIM(cst_marital_status)) = 'S' THEN 'Single'
                ELSE 'n/a'
            END AS cst_marital_status,

            -- Standardize gender values.
            CASE
                WHEN UPPER(TRIM(cst_gndr)) = 'M' THEN 'Male'
                WHEN UPPER(TRIM(cst_gndr)) = 'F' THEN 'Female'
                ELSE 'n/a'
            END AS cst_gndr,

            cst_create_date
        FROM
        (
            -- Identify the latest customer record using ROW_NUMBER().
            SELECT
                *,
                ROW_NUMBER() OVER (
                    PARTITION BY cst_id
                    ORDER BY cst_create_date DESC
                ) AS flag_last
            FROM Bronze.crm_cust_info
            WHERE cst_id IS NOT NULL
        ) t
        WHERE flag_last = 1;

        -- Calculate and display customer table loading duration.
        SET @end_time = GETDATE();

        PRINT 'Load Duration '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR)
            + ' seconds';


        -- =====================================================
        -- 2. CRM Product Information
        -- =====================================================

        SET @start_time = GETDATE();

        -- Remove existing records before loading cleansed product data.
        PRINT '>> Truncating the existing table: Silver.crm_prd_info';

        TRUNCATE TABLE Silver.crm_prd_info;

        PRINT '>> Inserting data into table: Silver.crm_prd_info';

        -- Transform product keys, replace missing costs, standardize product lines,
        -- and calculate product end dates using LEAD().
        INSERT INTO Silver.crm_prd_info
        (
            prd_id,
            cat_id,
            prd_key,
            prd_nm,
            prd_cost,
            prd_line,
            prd_start_dt,
            prd_end_dt
        )

        SELECT
            prd_id,

            -- Extract category ID and replace the hyphen with an underscore.
            REPLACE(SUBSTRING(prd_key, 1, 5), '-', '_') AS cat_id,

            -- Extract the product key by removing the category prefix.
            SUBSTRING(prd_key, 7, LEN(prd_key)) AS prd_key,

            prd_nm,

            -- Replace NULL product costs with zero.
            ISNULL(prd_cost, 0) AS prd_cost,

            -- Standardize product line abbreviations into readable values.
            CASE UPPER(TRIM(prd_line))
                WHEN 'M' THEN 'Mountain'
                WHEN 'S' THEN 'Other Sales'
                WHEN 'R' THEN 'Road'
                WHEN 'T' THEN 'Touring'
                ELSE 'n/a'
            END AS prd_line,

            CAST(prd_start_dt AS DATE) AS prd_start_dt,

            -- Calculate product end date using the next product start date.
            CAST(
                LEAD(prd_start_dt) OVER (
                    PARTITION BY prd_key
                    ORDER BY prd_start_dt
                ) - 1 AS DATE
            ) AS prd_end_dt

        FROM Bronze.crm_prd_info;

        SET @end_time = GETDATE();

        PRINT 'Load Duration '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR)
            + ' seconds';


        -- =====================================================
        -- 3. CRM Sales Details
        -- =====================================================

        SET @start_time = GETDATE();

        -- Remove existing records before loading cleansed sales data.
        PRINT '>> Truncating the existing table: Silver.crm_sales_details';

        TRUNCATE TABLE Silver.crm_sales_details;

        PRINT '>> Inserting data into table: Silver.crm_sales_details';

        -- Validate date formats, correct invalid sales amounts,
        -- and calculate missing or invalid prices.
        INSERT INTO Silver.crm_sales_details
        (
            sls_ord_num,
            sls_prd_key,
            sls_cust_id,
            sls_order_dt,
            sls_ship_dt,
            sls_due_dt,
            sls_sales,
            sls_quantity,
            sls_price
        )

        SELECT
            sls_ord_num,
            sls_prd_key,
            sls_cust_id,

            -- Validate order date before converting it into DATE format.
            CASE
                WHEN LEN(sls_order_dt) != 8 OR sls_order_dt <= 0 THEN NULL
                ELSE CAST(CAST(sls_order_dt AS VARCHAR) AS DATE)
            END AS sls_order_dt,

            -- Validate shipping date before converting it into DATE format.
            CASE
                WHEN LEN(sls_ship_dt) != 8 OR sls_ship_dt <= 0 THEN NULL
                ELSE CAST(CAST(sls_ship_dt AS VARCHAR) AS DATE)
            END AS sls_ship_dt,

            -- Validate due date before converting it into DATE format.
            CASE
                WHEN LEN(sls_due_dt) != 8 OR sls_due_dt <= 0 THEN NULL
                ELSE CAST(CAST(sls_due_dt AS VARCHAR) AS DATE)
            END AS sls_due_dt,

            -- Recalculate sales amount when the existing value is invalid.
            CASE
                WHEN sls_sales <= 0
                    OR sls_sales IS NULL
                    OR sls_sales != sls_quantity * ABS(sls_price)
                THEN sls_quantity * ABS(sls_price)
                ELSE sls_sales
            END AS sls_sales,

            sls_quantity,

            -- Calculate price when the existing price is invalid or missing.
            -- NULLIF prevents division by zero when quantity is zero.
            CASE
                WHEN sls_price <= 0 OR sls_price IS NULL
                THEN sls_sales / NULLIF(sls_quantity, 0)
                ELSE sls_price
            END AS sls_price

        FROM Bronze.crm_sales_details;

        SET @end_time = GETDATE();

        PRINT 'Load Duration '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR)
            + ' seconds';


        -- =====================================================
        -- 4. ERP Customer Information
        -- =====================================================

        SET @start_time = GETDATE();

        -- Remove existing records before loading cleansed ERP customer data.
        PRINT '>> Truncating the existing table: Silver.erp_cust_az12';

        TRUNCATE TABLE Silver.erp_cust_az12;

        PRINT '>> Inserting data into table: Silver.erp_cust_az12';

        -- Standardize customer IDs, validate birth dates,
        -- and normalize gender values.
        INSERT INTO Silver.erp_cust_az12
        (
            cid,
            bdate,
            gen
        )

        SELECT

            -- Remove the 'NAS' prefix from customer IDs where present.
            CASE
                WHEN cid LIKE 'NAS%' THEN SUBSTRING(cid, 4, LEN(cid))
                ELSE cid
            END AS cid,

            -- Replace future birth dates with NULL.
            CASE
                WHEN bdate > GETDATE() THEN NULL
                ELSE bdate
            END AS bdate,

            -- Standardize gender values into Male and Female.
            CASE
                WHEN UPPER(TRIM(gen)) IN ('M', 'Male') THEN 'Male'
                WHEN UPPER(TRIM(gen)) IN ('F', 'Female') THEN 'Female'
                ELSE 'n/a'
            END AS gen

        FROM Bronze.erp_cust_az12;

        SET @end_time = GETDATE();

        PRINT 'Load Duration '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR)
            + ' seconds';


        -- =====================================================
        -- 5. ERP Location Information
        -- =====================================================

        SET @start_time = GETDATE();

        -- Remove existing records before loading cleansed location data.
        PRINT '>> Truncating the existing table: Silver.erp_loc_a101';

        TRUNCATE TABLE Silver.erp_loc_a101;

        PRINT '>> Inserting data into table: Silver.erp_loc_a101';

        -- Standardize customer IDs and country names.
        -- Replace missing or blank country values with 'n/a'.
        INSERT INTO Silver.erp_loc_a101
        (
            cid,
            cntry
        )

        SELECT

            -- Remove hyphens from customer IDs.
            REPLACE(cid, '-', '') AS cid,

            -- Standardize country names and handle missing values.
            CASE
                WHEN TRIM(cntry) = 'DE' THEN 'Germany'
                WHEN TRIM(cntry) IN ('US', 'USA') THEN 'Unites States'
                WHEN TRIM(cntry) = '' OR cntry IS NULL THEN 'n/a'
                ELSE TRIM(cntry)
            END AS cntry

        FROM Bronze.erp_loc_a101;

        SET @end_time = GETDATE();

        PRINT 'Load Duration '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR)
            + ' seconds';


        -- =====================================================
        -- 6. ERP Product Category Information
        -- =====================================================

        SET @start_time = GETDATE();

        -- Load product category information into the Silver layer.
        -- Note: The original script truncates crm_prd_info here;
        -- this section should truncate the ERP target table instead.
        PRINT '>> Truncating the existing table: Silver.crm_prd_info';

        TRUNCATE TABLE Silver.crm_prd_info;

        PRINT '>> Inserting data into table: Silver.erp_px_cat_g1v2';

        INSERT INTO Silver.erp_px_cat_g1v2
        (
            id,
            cat,
            subcat,
            maintenance
        )

        -- Copy the product category attributes from the Bronze layer.
        SELECT
            id,
            cat,
            subcat,
            maintenance

        FROM Bronze.erp_px_cat_g1v2;

        SET @end_time = GETDATE();

        PRINT 'Load Duration '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR)
            + ' seconds';


        -- =====================================================
        -- Silver Layer Loading Summary
        -- =====================================================

        -- Capture the end time and calculate the total batch duration.
        SET @batch_end_time = GETDATE();

        PRINT 'Total duration for Bronze to Silver data Migration: '
            + CAST(
                DATEDIFF(SECOND, @batch_start_time, @batch_end_time)
                AS NVARCHAR
            )
            + ' seconds';


    END TRY

    BEGIN CATCH

        -- =====================================================
        -- Error Handling
        -- =====================================================

        -- Display error details if any operation fails during execution.
        PRINT '******************************************************';
        PRINT 'Error Occurred While Loading Data Into Silver Layer';

        PRINT 'Error Message: ' + ERROR_MESSAGE();

        PRINT 'Error Number: '
            + CAST(ERROR_NUMBER() AS NVARCHAR);

        PRINT 'Error State: '
            + CAST(ERROR_STATE() AS NVARCHAR);

        PRINT '******************************************************';

    END CATCH

END;
```
