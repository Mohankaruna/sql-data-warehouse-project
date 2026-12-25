# Naming Conventions

This document defines the naming standards used for schemas, tables, views, columns, and other database objects in the data warehouse to ensure consistency and readability.

## Table of Contents

1. [General Principles](#general-principles)
2. [Table Naming Conventions](#table-naming-conventions)
   - [Bronze Rules](#bronze-rules)
   - [Silver Rules](#silver-rules)
   - [Gold Rules](#gold-rules)
3. [Column Naming Conventions](#column-naming-conventions)
   - [Surrogate Keys](#surrogate-keys)
   - [Technical Columns](#technical-columns)
4. [Stored Procedure Naming Conventions](#stored-procedure-naming-conventions)

---

## General Principles

- **Naming Style:** Use lowercase letters with underscores (`_`) to separate words (snake_case).
- **Language:** Use English for all database object names.
- **Reserved Words:** Avoid using SQL reserved keywords as object names.

## Table Naming Conventions

### Bronze Rules

- Table names must follow the original source system naming structure without unnecessary renaming.
- **`<sourcesystem>_<entity>`**
  - `<sourcesystem>`: Source system name (e.g., `crm`, `erp`).
  - `<entity>`: Original table name from the source system.
  - Example: `crm_cust_info` → Customer information from the CRM system.

### Silver Rules

- Maintain the source system naming structure to preserve consistency and traceability.
- **`<sourcesystem>_<entity>`**
  - `<sourcesystem>`: Source system name (e.g., `crm`, `erp`).
  - `<entity>`: Original table name from the source system.
  - Example: `crm_cust_info` → Cleaned customer information from the CRM system.

### Gold Rules

- Use meaningful, business-oriented names with a category prefix.
- **`<category>_<entity>`**
  - `<category>`: Identifies the table type, such as `dim` (dimension) or `fact` (fact table).
  - `<entity>`: Descriptive business entity (e.g., `customers`, `products`, `sales`).
  - Examples:
    - `dim_customers` → Customer dimension.
    - `fact_sales` → Sales transaction fact table.

#### Glossary of Category Patterns

| Pattern | Meaning | Examples |
|---|---|---|
| `dim_` | Dimension table | `dim_customers`, `dim_products` |
| `fact_` | Fact table | `fact_sales` |
| `report_` | Reporting table | `report_customers`, `report_sales_monthly` |

## Column Naming Conventions

### Surrogate Keys

- All surrogate keys in dimension tables must use the suffix `_key`.
- **`<entity>_key`**
  - `<entity>`: Name of the business entity.
  - `_key`: Identifies the column as a surrogate key.
  - Example: `customer_key` → Surrogate key in `dim_customers`.

### Technical Columns

- System-generated metadata columns must use the prefix `dwh_`.
- **`dwh_<column_name>`**
  - `dwh`: Identifies warehouse-generated metadata.
  - `<column_name>`: Describes the column's purpose.
  - Example: `dwh_create_date` → Stores the date when a record was loaded into the data warehouse.

## Stored Procedure Naming Conventions

- Stored procedures used for data loading must follow the naming pattern:
- **`load_<layer>`**
  - `<layer>`: Represents the target data warehouse layer (`bronze`, `silver`, or `gold`).
  - Examples:
    - `load_bronze` → Loads data into the Bronze layer.
    - `load_silver` → Loads data into the Silver layer.
    - `load_gold` → Loads data into the Gold layer.
