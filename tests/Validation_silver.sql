-- ============================================================
-- CRM Customer Information: Data Quality Checks
-- ============================================================

-- Check for NULL values and duplicate customer IDs.
-- Expected: No result.
SELECT
    cst_id,
    COUNT(*)
FROM Bronze.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1 OR cst_id IS NULL;


-- Check for unwanted leading or trailing spaces in customer first names.
-- Expected: No result.
SELECT
    cst_firstname
FROM Bronze.crm_cust_info
WHERE cst_firstname != TRIM(cst_firstname);


-- Check gender values for standardization and consistency.
-- Review distinct values to ensure consistent formatting.
SELECT
    cst_gndr
FROM Silver.crm_cust_info;


-- ============================================================
-- CRM Product Information: Data Quality Checks
-- ============================================================

-- Check for NULL values and duplicate product IDs.
-- Expected: No result.
SELECT
    prd_id,
    COUNT(*)
FROM Silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1 OR prd_id IS NULL;


-- Check for unwanted leading or trailing spaces in product names.
-- Expected: No result.
SELECT
    prd_nm
FROM Silver.crm_prd_info
WHERE prd_nm != TRIM(prd_nm);


-- Check for NULL or negative product costs.
-- Expected: No result.
SELECT
    prd_cost
FROM Silver.crm_prd_info
WHERE prd_cost < 0 OR prd_cost IS NULL;


-- Review distinct product line values for standardization and consistency.
SELECT DISTINCT
    prd_line
FROM Silver.crm_prd_info;


-- Check for invalid product date ranges.
-- End date should not be earlier than the start date.
-- Expected: No result.
SELECT
    *
FROM Silver.crm_prd_info
WHERE prd_end_dt < prd_start_dt;


-- ============================================================
-- CRM Sales Details: Data Quality Checks
-- ============================================================

-- Identify invalid due dates by checking format, range, and valid date values.
-- Expected: No result.
SELECT
    NULLIF(sls_due_dt, 0) sls_due_dt
FROM Bronze.crm_sales_details
WHERE LEN(sls_due_dt) != 8
    OR sls_due_dt <= 0
    OR sls_due_dt > 20501223
    OR sls_due_dt < 19900431;


-- Check for invalid sales date sequences.
-- Order date should not be later than the shipping date or due date.
-- Expected: No result.
SELECT
    *
FROM Bronze.crm_sales_details
WHERE sls_order_dt > sls_ship_dt
    OR sls_order_dt > sls_due_dt;


-- Validate sales, quantity, and price values.
-- Check for NULLs, non-positive values, and incorrect sales calculations.
-- Expected: No result.
SELECT DISTINCT
    sls_sales,
    sls_quantity,
    sls_price
FROM Bronze.crm_sales_details
WHERE sls_sales <= 0
    OR sls_quantity <= 0
    OR sls_price <= 0
    OR sls_sales != sls_quantity * sls_price
    OR sls_sales IS NULL
    OR sls_quantity IS NULL
    OR sls_price IS NULL;


-- ============================================================
-- ERP Customer Information: Data Quality Checks
-- ============================================================

-- Identify customer birth dates that are in the future.
-- Expected: No result.
SELECT
    bdate
FROM Bronze.erp_cust_az12
WHERE bdate > GETDATE();


-- Review distinct gender values for standardization and consistency.
SELECT DISTINCT
    gen
FROM Bronze.erp_cust_az12;


-- ============================================================
-- ERP Location Information: Data Quality Checks
-- ============================================================

-- Review distinct country values for standardization and consistency.
SELECT DISTINCT
    cntry
FROM Bronze.erp_loc_a101
ORDER BY cntry;


-- ============================================================
-- ERP Product Category: Data Quality Checks
-- ============================================================

-- Check for unwanted leading or trailing spaces in product categories.
-- Expected: No result.
SELECT
    cat
FROM Bronze.erp_px_cat_g1v2
WHERE TRIM(cat) != cat;


-- Review distinct category values for standardization and consistency.
SELECT DISTINCT
    cat
FROM Bronze.erp_px_cat_g1v2
ORDER BY cat;


-- Review distinct subcategory values for standardization and consistency.
SELECT DISTINCT
    subcat
FROM Bronze.erp_px_cat_g1v2
ORDER BY subcat;


-- Review distinct maintenance values for standardization and consistency.
SELECT DISTINCT
    maintenance
FROM Bronze.erp_px_cat_g1v2
ORDER BY maintenance;
