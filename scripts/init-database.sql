/*
===============================================================================
    SQL DATA WAREHOUSE PROJECT
    Database Initialization & Schema Creation
===============================================================================

    Script Purpose:
        This script initializes the SQL Data Warehouse environment.

        It performs the following operations:
        1. Switches the database context to the master database.
        2. Checks whether the DataWarehouse database already exists.
        3. If it exists, switches it to SINGLE_USER mode and terminates
           existing connections.
        4. Drops the existing DataWarehouse database.
        5. Creates a fresh DataWarehouse database.
        6. Creates three schemas: Bronze, Silver, and Gold.

    WARNING:
        Running this script will permanently delete the existing
        DataWarehouse database and all its contents.

        Ensure that important data is backed up before execution.

    Database Platform:
        Microsoft SQL Server

===============================================================================
*/


-- ============================================================================
-- STEP 1: Switch to the master database
-- ============================================================================
-- The master database stores system-level information about SQL Server.
-- We use it to safely manage the creation and deletion of databases.

USE master;
GO


-- ============================================================================
-- STEP 2: Check whether the DataWarehouse database already exists
-- ============================================================================
-- sys.databases is a system catalog view that contains information about
-- all databases available on the SQL Server instance.
--
-- IF EXISTS checks whether a database named 'DataWarehouse' is present.
-- If it exists, the statements inside BEGIN and END will be executed.

IF EXISTS (
    SELECT 1
    FROM sys.databases
    WHERE name = 'DataWarehouse'
)
BEGIN

    -- ------------------------------------------------------------------------
    -- STEP 2.1: Set the database to SINGLE_USER mode
    -- ------------------------------------------------------------------------
    -- SINGLE_USER mode allows only one connection to access the database.
    --
    -- WITH ROLLBACK IMMEDIATE:
    -- Terminates other active connections and rolls back their incomplete
    -- transactions immediately.
    --
    -- This helps prevent connection-related errors while dropping
    -- the existing database.

    ALTER DATABASE DataWarehouse
    SET SINGLE_USER WITH ROLLBACK IMMEDIATE;


    -- ------------------------------------------------------------------------
    -- STEP 2.2: Drop the existing DataWarehouse database
    -- ------------------------------------------------------------------------
    -- DROP DATABASE permanently removes the database and its contents.
    -- This ensures that a fresh database can be created.

    DROP DATABASE DataWarehouse;

END;
GO


-- ============================================================================
-- STEP 3: Create a fresh DataWarehouse database
-- ============================================================================
-- CREATE DATABASE creates a new database named 'DataWarehouse'.
-- All project tables, schemas, and other database objects will be created
-- inside this database.

CREATE DATABASE DataWarehouse;
GO


-- ============================================================================
-- STEP 4: Switch to the DataWarehouse database
-- ============================================================================
-- USE DataWarehouse:
-- Changes the current database context to DataWarehouse.
--
-- This ensures that all subsequent database objects, such as schemas,
-- tables, and views, are created inside the DataWarehouse database
-- instead of the master database.
--
-- GO:
-- Separates the SQL statements into batches and executes the previous batch.

USE DataWarehouse;
GO

-- ============================================================================
-- STEP 5: Create the Bronze, Silver, and Gold schemas
-- ============================================================================
-- A schema is a logical container used to organize database objects
-- such as tables, views, and stored procedures.
--
-- Bronze Layer:
-- Stores raw data exactly as received from the source systems.
--
-- Silver Layer:
-- Stores cleansed, standardized, and transformed data.
--
-- Gold Layer:
-- Stores business-ready data organized for analytical reporting.


-- Create Bronze Schema
CREATE SCHEMA Bronze;
GO


-- Create Silver Schema
CREATE SCHEMA Silver;
GO


-- Create Gold Schema
CREATE SCHEMA Gold;
GO


-- ============================================================================
-- END OF SCRIPT
-- ============================================================================
-- The DataWarehouse database has been initialized with three schemas:
--
--     1. Bronze
--     2. Silver
--     3. Gold
--
-- These schemas will be used to implement the Medallion Architecture
-- throughout the SQL Data Warehouse project.
-- ============================================================================
