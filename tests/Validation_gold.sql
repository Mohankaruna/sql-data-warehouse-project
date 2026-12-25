/*
===============================================================================
Quality Checks: Gold Layer
===============================================================================
Script Purpose:
    Validates the Gold layer to ensure surrogate key uniqueness and
    referential integrity between Fact and Dimension tables.

    Expected Result:
        - No duplicate surrogate keys in dimension tables.
        - No unmatched customer or product records in the fact table.

===============================================================================
*/


-- =============================================================================
-- Checking: gold.dim_customers
-- =============================================================================

-- Check for duplicate customer surrogate keys.
-- Expected: No results.
SELECT
    customer_key,
    COUNT(*) AS duplicate_count
FROM gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1;


-- =============================================================================
-- Checking: gold.dim_products
-- =============================================================================

-- Check for duplicate product surrogate keys.
-- Expected: No results.
SELECT
    product_key,
    COUNT(*) AS duplicate_count
FROM gold.dim_products
GROUP BY product_key
HAVING COUNT(*) > 1;


-- =============================================================================
-- Checking: gold.fact_sales
-- =============================================================================

-- Validate relationships between the sales fact table and dimension tables.
-- Expected: No results (every sale should have matching customer and product keys).
SELECT *
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
    ON c.customer_key = f.customer_key
LEFT JOIN gold.dim_products p
    ON p.product_key = f.product_key
WHERE p.product_key IS NULL
   OR c.customer_key IS NULL;
```
