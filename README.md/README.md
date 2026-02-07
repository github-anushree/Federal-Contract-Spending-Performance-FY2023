# Federal Contract Spending Performance — FY2023

## 📌 Project Overview

This project is an **end-to-end analytics solution** built to analyze **U.S. federal contract spending for FY2023**, following real-world **data engineering and business intelligence best practices**.

The goal of this project is to demonstrate how **raw, large-scale government data** can be:

- Ingested into a **relational database**
- Modeled using a **star schema**
- Validated and cleaned using **Python**
- Visualized through an **executive-level Power BI dashboard**

---

## ⚠️ Important Note

This project uses **publicly available government data** and is created strictly for **learning and portfolio purposes**.  
It does **not** represent any company, client, or confidential dataset.

---

## 📊 Data Source

- **Source:** USAspending.gov  
- **Dataset:** Federal Contract Transactions — FY2023  
- **Nature:** Public, non-confidential government dataset  

### Raw Dataset Characteristics

- ~404,526 rows  
- ~297 columns  
- Multiple CSV files split by size  

---

# 🧰 Tech Stack

### 💾 Database
![MySQL](https://img.shields.io/badge/MySQL-005C84?style=for-the-badge&logo=mysql&logoColor=white)

### 🐍 Data Processing
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)
![SQLAlchemy](https://img.shields.io/badge/SQLAlchemy-D71F00?style=for-the-badge)
![PyMySQL](https://img.shields.io/badge/PyMySQL-000000?style=for-the-badge)

### 📊 Visualization & BI
![Power BI](https://img.shields.io/badge/PowerBI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)

### ⚙️ Version Control
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github)

---

# 🏗️ Project Architecture

## Mermaid Diagram


flowchart LR

A[Raw CSV Files - USAspending.gov]
B[MySQL Staging Table]
C[SQL Transformations]
D[Star Schema Data Model]
E[Python Cleaning & Validation]
F[Processed Analytical Tables]
G[Power BI Dashboard]
H[Executive Insights]

A --> B
B --> C
C --> D
D --> E
E --> F
F --> G
G --> H



## ASCII Architecture (Fallback)

Raw CSV Files
      │
      ▼
MySQL Staging Tables
      │
      ▼
SQL Transformations
      │
      ▼
Star Schema Model
(Fact + Dimension Tables)
      │
      ▼
Python Data Quality Automation
      │
      ▼
Processed Analytical Tables
      │
      ▼
Power BI Dashboard
      │
      ▼
Business Insights

## 🗄️ Database Design (MySQL)

### Schema Strategy

#### Staging Table
- **Table:** `stg_contract_transactions`
- Loaded via `LOAD DATA LOCAL INFILE`
- Initial validation and filtering performed in SQL

#### Fact Table
- **Table:** `fact_contract_transactions`
- ~404K rows
- Contains financial measures and transaction-level data

#### Dimension Tables
- `dim_agency`
- `dim_location`
- `dim_recipient`

Built using **surrogate keys** for analytical robustness.

---

### Key Modeling Decisions

- Used **surrogate keys** instead of natural keys to handle:
  - Null values
  - Duplicate records
  - Inconsistent source values
- Designed for **Power BI performance** and clean relationships
- Avoided heavy DAX by pushing transformation logic into **SQL and Python**

---

## 🧪 Data Quality & Validation

### SQL Validation (Phase 2D)

- Row count checks
- Null checks on critical columns
- Date range validation
- Financial sanity checks (minimum / maximum obligation values)

---

### Python Cleaning (Phase 3E & Phase 4)

- Identified invalid geographic values (e.g., numeric values in state fields)
- Rebuilt `dim_location` directly from raw CSV files using Python

#### Automated Validation Checks
- Null ratio analysis
- Duplicate key detection
- Schema drift validation

Validated dimension tables were written back into **MySQL**.

---

## 🧠 Python Automation

### Script Location

src/
├── data_cleaning.py
└── validation.py


### Libraries Used
- pandas
- sqlalchemy
- pymysql
- re

Python was used only where SQL was not sufficient, closely mimicking **real-world analytics workflows**.

---

## 📈 Power BI Dashboard

### Dashboard Focus
Executive-level overview of **FY2023 federal contract spending**.

---

### Key KPIs
- Total Federal Obligation
- Distinct Awards
- Average Award Value
- Total Transactions
- YoY Revenue Growth

---

### Visuals Included
- Federal obligation trend (FY2023)
- Top awarding agencies by obligation
- Obligation by performance state and city
- Interactive slicers:
  - Agency
  - Award Type
  - Geography

---

### UX Enhancements
- Clean star-schema relationships
- Hidden technical columns
- Custom DAX measures
- Dedicated introduction page for business context
- Tooltip strategy for KPI clarity

---

## 📁 Repository Structure

BUSINESS-PERFORMANCE-ANALYTICS/
│
├── data/
│ ├── raw/ # Not committed – very large files
│ └── processed/ # Cleaned, analysis-ready datasets
│
├── doc/
│ ├── data_dictionary.md
│ ├── kpi_definitions.md
│ ├── Phase 4 Python Data Quality Automation.md
│ └── Phase 5 Power BI Service & Refresh Strategy.md
│
├── sql/
│ ├── schema.sql
│ ├── transformations.sql
│ └── exports/
│
├── src/
│ ├── data_cleaning.py
│ └── validation.py
│
├── power bi/
│ └── project2_business_performance_powerbi.pbix
│
├── images/
│ └── dashboard & table previews
│
└── README.md


---

## 🚫 Why Raw Data Is Not Included in GitHub

The original raw CSV files are very large and exceed GitHub’s practical size limits.

To ensure:
- Clean version control
- Faster repository cloning
- Repository stability

👉 All large raw CSV files were intentionally excluded.

### ✔ Instead, this repository includes:
- SQL schema and transformations
- Python data cleaning and validation logic
- Processed / cleaned datasets
- Power BI dashboard
- Complete documentation

This mirrors **real enterprise analytics repositories**, where raw data is stored externally (data lake or warehouse), not in GitHub.

---

## 🔄 Refresh & Deployment Strategy

- Designed for **Power BI Service**
- Incremental refresh ready
- MySQL → Power BI connector
- Python scripts can be scheduled externally using:
  - Task Scheduler
  - Airflow
  - CI pipelines

---

## 🎯 Key Takeaways

This project demonstrates:
- Real-world SQL data modeling
- Handling messy government datasets
- Python-driven data quality automation
- BI-first schema design
- Executive-grade Power BI reporting
- End-to-end ownership of the analytics lifecycle

---

## 👤 Author

**Anushree Kashyap**  
Data Analyst | SQL | Python | Power BI

