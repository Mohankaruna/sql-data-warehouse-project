# SQL Data Warehouse Project

## 🏆 "Achievement Unlocked! Made Possible with the Guidance of Baraa."

This project was developed as part of my Data Engineering learning journey by following the SQL Data Warehouse tutorial from **Data With Baraa**.

A big thanks to Baraa Khatib Salkini for providing an excellent learning resource and practical guidance throughout the project.

If you have also completed this project by following his tutorial, share your implementation and showcase your learning journey!

**Built with Data With Baraa**

[![Built with Data With Baraa](https://img.shields.io/badge/Built_with-Data_With_Baraa-F5B301?style=for-the-badge)](https://github.com/DataWithBaraa/sql-data-warehouse-project)

**Original Tutorial Repository:** [SQL Data Warehouse Project – Data With Baraa](https://github.com/DataWithBaraa/sql-data-warehouse-project)

## 📖 Project Overview

This project focuses on designing and implementing a modern **SQL Data Warehouse using Microsoft SQL Server** to consolidate sales data from multiple source systems and transform raw data into meaningful, analytics-ready information.

The project follows a structured Data Engineering approach, covering data warehouse architecture, ETL development, data cleaning, data integration, dimensional modeling, and analytical SQL queries.

### Key Activities

1. **Data Warehouse Architecture:** Design a modern three-layer architecture consisting of Bronze, Silver, and Gold layers.
2. **ETL Development:** Extract data from source CSV files, transform it by applying data quality rules, and load it into the respective warehouse layers.
3. **Data Transformation & Integration:** Clean, standardize, and integrate data from ERP and CRM source systems.
4. **Data Modeling:** Develop a business-friendly Star Schema using fact and dimension tables.
5. **Data Analysis:** Write SQL queries to answer business questions and generate meaningful insights from the warehouse.

---

## 🏗️ Data Architecture

The project follows a modern three-layer Medallion Architecture to organize and process data through different stages.

![Data Warehouse Architecture](docs/DWH_Architecture.png)

- **Bronze Layer:** Raw Data | Data Ingestion | Source Data
- **Silver Layer:** Data Cleansing | Data Validation | Data Integration
- **Gold Layer:** Business-Ready Data | Star Schema | Analytics & Reporting

---

## 🛠️ Technologies & Tools

The following technologies and tools are used throughout this project:

- **Microsoft SQL Server:** Database management and data warehouse development.
- **SQL Server Management Studio (SSMS):** Writing, executing, and managing SQL queries.
- **SQL (T-SQL):** Data extraction, transformation, cleansing, and analytical queries.
- **Git & GitHub:** Version control and project documentation.
- **Draw.io:** Designing data warehouse architecture and data models.
- **CSV Files:** Source data for ERP and CRM systems.

---

## 🚀 Project Requirements

### Building the Data Warehouse – Data Engineering

#### 🎯 Objective

Design and develop a modern SQL Data Warehouse using Microsoft SQL Server to consolidate sales data from multiple source systems, ensuring data quality, consistency, and accessibility for analytical reporting and business decision-making.

#### 📌 Project Specifications

**1. Data Sources**
- Import data from two source systems: ERP and CRM.
- Use CSV files as the primary source data.
- Understand and analyze the structure of the source datasets.

**2. Data Quality & Transformation**
- Identify and resolve data quality issues.
- Handle missing, duplicate, and inconsistent records.
- Standardize data formats and values.
- Apply appropriate data transformation rules before loading data into the final layer.

**3. Data Integration**
- Combine data from ERP and CRM systems.
- Establish relationships between different datasets.
- Ensure consistency and reliability across integrated data.

**4. Data Warehouse Architecture**
- Implement a three-layer architecture:
  - **Bronze Layer:** Store raw data from source systems.
  - **Silver Layer:** Clean, standardize, and transform the raw data.
  - **Gold Layer:** Store business-ready data using fact and dimension tables.

**5. Data Modeling**
- Design a Star Schema for analytical workloads.
- Create fact and dimension tables.
- Establish appropriate primary and foreign key relationships.
- Build a user-friendly data model for reporting and analysis.

**6. Project Scope**
- Focus on processing and analyzing the latest available dataset.
- Historical data tracking and historization are outside the current project scope.

**7. Documentation**
- Document the warehouse architecture and ETL workflow.
- Maintain data model documentation.
- Explain transformation rules and data quality checks.
- Provide SQL scripts and project execution instructions.

---

## 📂 Project Structure

The repository is organized into structured folders to maintain code readability and simplify project execution.

```text
sql-data-warehouse-project/
│
├── datasets/
│   ├── source_erp/
│   └── source_crm/
│
├── docs/
│   ├── architecture/
│   │   └── DWH_Architecture.png
│   ├── data_models/
│   └── project_documentation/
│
├── scripts/
│   ├── bronze/
│   ├── silver/
│   └── gold/
│
├── tests/
│
└── README.md
```

---

## 🎯 Learning Outcomes

Through this project, I aim to strengthen my practical understanding of:

- SQL Server and advanced T-SQL concepts.
- Data Warehouse architecture and design principles.
- ETL pipeline development.
- Data cleaning and transformation techniques.
- Data integration from multiple source systems.
- Dimensional modeling and Star Schema design.
- Fact and dimension tables.
- Analytical SQL and business reporting.
- Git and GitHub for project version control.

---

## 👨‍💻 Project Goal

The goal of this project is to gain hands-on experience in solving real-world Data Engineering problems by building a structured SQL Data Warehouse from raw source data to analytics-ready datasets.

---

## 🛡️ License

This project is licensed under the **MIT License**. You are free to use, modify, and share it with appropriate attribution.

---

## 👨‍💻 About Me

Hi, I'm **Mohankumar Karunakaran**, a Computer Science and Engineering graduate passionate about Data Engineering and building data-driven solutions.

I'm continuously developing my skills in SQL, Python, Azure, PySpark, and modern Data Engineering technologies through hands-on projects and practical learning.

My goal is to build strong technical expertise in designing, developing, and optimizing scalable data pipelines and data warehouse solutions.

---


[![Built with Data With Baraa](https://img.shields.io/badge/Built_with-Data_With_Baraa-F5B301?style=for-the-badge)](https://github.com/DataWithBaraa/sql-data-warehouse-project)
