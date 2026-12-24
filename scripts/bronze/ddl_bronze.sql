/*
===============================================================================
    BRONZE LAYER - TABLE CREATION SCRIPT
===============================================================================

    Script Purpose:
        This script creates the Bronze Layer tables in the DataWarehouse
        database to store raw data extracted from CRM and ERP source systems.

    Bronze Layer:
        The Bronze Layer is the first layer of the Medallion Architecture.
        It stores raw data from source systems with minimal or no
        transformations, preserving the original source data structure.

    Operations Performed:
        1. Check whether each table already exists in the Bronze schema.
        2. Drop the existing table if it is already present.
        3. Create a fresh table with the required columns and data types.
        4. Organize CRM and ERP source data into separate tables.

    Source Systems:
        CRM - Customer Relationship Management
        ERP - Enterprise Resource Planning

    Tables Created:
        CRM:
            1. Bronze.crm_cust_info
            2. Bronze.crm_prd_info
            3. Bronze.crm_sales_details

        ERP:
            4. Bronze.erp_loc_a101
            5. Bronze.erp_cust_az12
            6. Bronze.erp_px_cat_g1v2

    Database:
        DataWarehouse

===============================================================================
*/


-- ============================================================================
-- STEP 1: Create CRM Customer Information Table
-- ============================================================================
-- Source System: CRM
-- Purpose:
-- Stores raw customer information received from the CRM source system.
--
-- Column Details:
-- cst_id              : Unique identifier of the customer.
-- cst_key             : Business key assigned to the customer.
-- cst_firstname       : Customer's first name.
-- cst_lastname        : Customer's last name.
-- cst_marital_status  : Customer's marital status.
-- cst_gndr            : Customer's gender.
-- cst_create_date     : Date on which the customer record was created.
--
-- OBJECT_ID():
-- Checks whether the specified database object exists.
--
-- 'U' represents a user-defined table.
--
-- If the table already exists, DROP TABLE removes it before recreation.

IF OBJECT_ID('Bronze.crm_cust_info', 'U') IS NOT NULL
    DROP TABLE Bronze.crm_cust_info;
GO

-- Create the CRM Customer Information table.

CREATE TABLE Bronze.crm_cust_info (
    cst_id              INT,
    cst_key             NVARCHAR(50),
    cst_firstname       NVARCHAR(50),
    cst_lastname        NVARCHAR(50),
    cst_marital_status  NVARCHAR(50),
    cst_gndr            NVARCHAR(50),
    cst_create_date     DATE
);
GO


-- ============================================================================
-- STEP 2: Create CRM Product Information Table
-- ============================================================================
-- Source System: CRM
-- Purpose:
-- Stores raw product information received from the CRM source system.
--
-- Column Details:
-- prd_id       : Unique identifier of the product.
-- prd_key      : Business key assigned to the product.
-- prd_nm       : Name of the product.
-- prd_cost     : Cost associated with the product.
-- prd_line     : Product category or product line.
-- prd_start_dt : Starting date of the product's validity.
-- prd_end_dt   : Ending date of the product's validity.
--
-- DATETIME:
-- Stores date and time values, including hours, minutes, and seconds.

IF OBJECT_ID('Bronze.crm_prd_info', 'U') IS NOT NULL
    DROP TABLE Bronze.crm_prd_info;
GO

-- Create the CRM Product Information table.

CREATE TABLE Bronze.crm_prd_info (
    prd_id       INT,
    prd_key      NVARCHAR(50),
    prd_nm       NVARCHAR(50),
    prd_cost     INT,
    prd_line     NVARCHAR(50),
    prd_start_dt DATETIME,
    prd_end_dt   DATETIME
);
GO


-- ============================================================================
-- STEP 3: Create CRM Sales Details Table
-- ============================================================================
-- Source System: CRM
-- Purpose:
-- Stores raw sales transaction information received from the CRM source
-- system. This table contains order, customer, product, and sales details.
--
-- Column Details:
-- sls_ord_num  : Sales order number.
-- sls_prd_key  : Business key identifying the purchased product.
-- sls_cust_id  : Customer identifier associated with the sales order.
-- sls_order_dt : Order date stored in the source as an integer.
-- sls_ship_dt  : Shipping date stored in the source as an integer.
-- sls_due_dt   : Due date stored in the source as an integer.
-- sls_sales    : Total sales amount.
-- sls_quantity : Quantity of products sold.
-- sls_price    : Price of the product.
--
-- Note:
-- The date columns are intentionally defined as INT because the source
-- system provides these values in an integer-based date format.
-- Appropriate date conversions can be performed in the Silver Layer.

IF OBJECT_ID('Bronze.crm_sales_details', 'U') IS NOT NULL
    DROP TABLE Bronze.crm_sales_details;
GO

-- Create the CRM Sales Details table.

CREATE TABLE Bronze.crm_sales_details (
    sls_ord_num  NVARCHAR(50),
    sls_prd_key  NVARCHAR(50),
    sls_cust_id  INT,
    sls_order_dt INT,
    sls_ship_dt  INT,
    sls_due_dt   INT,
    sls_sales    INT,
    sls_quantity INT,
    sls_price    INT
);
GO


-- ============================================================================
-- STEP 4: Create ERP Location Information Table
-- ============================================================================
-- Source System: ERP
-- Purpose:
-- Stores raw customer location and country information received from
-- the ERP source system.
--
-- Column Details:
-- cid   : Customer identifier used by the ERP system.
-- cntry : Country associated with the customer.
--
-- This table can later be integrated with CRM customer information
-- using the appropriate customer business key.

IF OBJECT_ID('Bronze.erp_loc_a101', 'U') IS NOT NULL
    DROP TABLE Bronze.erp_loc_a101;
GO

-- Create the ERP Location Information table.

CREATE TABLE Bronze.erp_loc_a101 (
    cid    NVARCHAR(50),
    cntry  NVARCHAR(50)
);
GO


-- ============================================================================
-- STEP 5: Create ERP Customer Information Table
-- ============================================================================
-- Source System: ERP
-- Purpose:
-- Stores additional customer information received from the ERP system.
--
-- Column Details:
-- cid   : Customer identifier used by the ERP system.
-- bdate : Customer's birth date.
-- gen   : Gender information associated with the customer.
--
-- This table provides additional customer attributes that can be integrated
-- with the CRM customer information during the Silver Layer transformation.

IF OBJECT_ID('Bronze.erp_cust_az12', 'U') IS NOT NULL
    DROP TABLE Bronze.erp_cust_az12;
GO

-- Create the ERP Customer Information table.

CREATE TABLE Bronze.erp_cust_az12 (
    cid    NVARCHAR(50),
    bdate  DATE,
    gen    NVARCHAR(50)
);
GO


-- ============================================================================
-- STEP 6: Create ERP Product Category Information Table
-- ============================================================================
-- Source System: ERP
-- Purpose:
-- Stores product category, subcategory, and maintenance information
-- received from the ERP source system.
--
-- Column Details:
-- id          : Product identifier or product business key.
-- cat         : Product category.
-- subcat      : Product subcategory.
-- maintenance : Indicates product maintenance information.
--
-- This information can later be integrated with CRM product information
-- to build a consolidated product dimension in the Gold Layer.

IF OBJECT_ID('Bronze.erp_px_cat_g1v2', 'U') IS NOT NULL
    DROP TABLE Bronze.erp_px_cat_g1v2;
GO

-- Create the ERP Product Category Information table.

CREATE TABLE Bronze.erp_px_cat_g1v2 (
    id           NVARCHAR(50),
    cat          NVARCHAR(50),
    subcat       NVARCHAR(50),
    maintenance  NVARCHAR(50)
);
GO


-- ============================================================================
-- END OF SCRIPT
-- ============================================================================
-- Successfully created six Bronze Layer tables to store raw CRM and ERP data.
--
-- These tables will serve as the source for subsequent data loading,
-- data quality checks, cleansing, and transformation processes in the
-- Silver Layer.
--
-- Next Step:
-- Load the source CSV files into the corresponding Bronze Layer tables.
-- ============================================================================
