# SQL_DataWareHouse_Project
Hyeeeee,  This project focuses on building a modern SQL Server Data Warehouse using ETL processes to integrate data from multiple sources, clean and transform raw data, and organize it into structured layers (Bronze, Silver, and Gold). It includes database architecture design, data loading, data transformation, and analytical data modeling .
# SQL Data Warehouse Project

## 📌 Project Overview
This project demonstrates the development of a modern SQL Server Data Warehouse designed to consolidate data from multiple source systems, transform raw data into clean and structured datasets, and provide a reliable foundation for business analytics and reporting.

The project follows a Medallion Architecture (Bronze, Silver, and Gold layers) and implements ETL processes to ensure data quality, consistency, and usability.

## 🎯 Project Objectives
- Build a centralized Data Warehouse using SQL Server.
- Integrate data from multiple source systems.
- Implement ETL processes for data extraction, transformation, and loading.
- Clean and validate data to improve data quality.
- Organize data into Bronze, Silver, and Gold layers.
- Design analytical data models using Fact and Dimension tables.
- Prepare business-ready datasets for reporting and analysis.

## 🏗️ Data Architecture

The project follows a Medallion Architecture consisting of three layers:

### 🥉 Bronze Layer
- Stores raw data from source systems.
- Preserves the original structure of the source data.
- Supports initial data ingestion.

### 🥈 Silver Layer
- Cleans and transforms raw data.
- Handles duplicates, missing values, and inconsistencies.
- Integrates data from multiple sources.

### 🥇 Gold Layer
- Contains business-ready and analytical datasets.
- Uses Fact and Dimension tables for data modeling.
- Supports reporting and business analysis.

## 🛠️ Technologies Used
- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL
- ETL Processes
- Git
- GitHub

## 🔄 Project Workflow
1. Requirements Analysis
2. Data Architecture Design
3. Project Initialization
4. Database and Schema Creation
5. Data Extraction and Loading
6. Data Cleaning and Transformation
7. Analytical Data Modeling
8. Data Validation and Quality Checks

## 📊 Key Skills Demonstrated
- SQL Database Design
- Data Integration
- ETL Development
- Data Cleaning and Transformation
- Data Modeling
- Data Quality Management
- Git and GitHub Project Management

## 📁 Project Structure
```text
sql-data-warehouse-project/
│
├── datasets/
│   ├── source_crm/
│   └── source_erp/
│
├── scripts/
│   ├── bronze/
│   ├── silver/
│   └── gold/
│
├── tests/
│
├── docs/
│
└── README.md
```

## 📈 Project Outcome
The final outcome is a structured SQL Server Data Warehouse that integrates multiple data sources, transforms raw data into reliable analytical datasets, and supports business intelligence and data-driven decision-making.

## 👩‍💻 Author
Data Analytics Learner | SQL Server | Data Warehousing | ETL | Business Intelligence

