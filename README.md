# COVID-19 SQL Analysis Project

## Project Overview
This project analyzes **COVID-19 data** using **PostgreSQL**.  
The goal is to extract key insights from a real-world dataset, ranging from basic information to advanced analysis, without using visualization tools. All analysis is performed through **SQL queries**, making it a fully database-driven project.

This repository includes everything needed to run the project locally, including the dataset, table creation script, and SQL queries from basic to advanced insights.

---

## Project Structure

covid_19/
├─ dataset/
│ └─ owid-covid-data-upd.csv # Main COVID-19 dataset in CSV format
├─ sql_queries/
│ ├─ 01_basic_analysis.sql # Basic metrics: total rows, unique countries/continents
│ ├─ 02_cases_analysis.sql # Worldwide cases, deaths, top 10 countries by cases/deaths
│ ├─ 03_continent_analysis.sql # Cases, deaths, and death % by continent
│ ├─ 04_vaccination.sql # Vaccination statistics worldwide and by continent
│ └─ 05_advanced_insights.sql # Recovery rates, cases growth trend, vaccination vs cases trend
└─ Table_creation.sql # Table creation and CSV import script


---

## SQL Files Description

### 1. `01_basic_analysis.sql`
- Calculates:  
  - Total rows in dataset  
  - Unique continents  
  - Number of countries  
  - Date range of dataset  

### 2. `02_cases_analysis.sql`
- Computes:  
  - Worldwide total cases  
  - Worldwide total deaths  
  - Death percentage  
  - Top 10 countries by cases and deaths  

### 3. `03_continent_analysis.sql`
- Analyzes:  
  - Cases by continent  
  - Deaths by continent  
  - Death percentage by continent  

### 4. `04_vaccination.sql`
- Calculates:  
  - Total vaccinations worldwide  
  - Vaccination percentage by continent  
  - Top 10 vaccinated countries  

### 5. `05_advanced_insights.sql`
- Advanced analysis:  
  - Recovery rate  
  - Cases growth trend by year  
  - Vaccination vs cases trend  

### 6. `Table_creation.sql`
- Creates the PostgreSQL table  
- Imports the CSV dataset  

---

## Key Metrics (Sample from Dataset)

| Metric | Value / Description |
|--------|------------------|
| Total Rows | 350,085 |
| Unique Countries | 243 |
| Unique Continents | 6 (Africa, Asia, Europe, North America, Oceania, South America) |
| Top 10 Countries by Cases | Check `02_cases_analysis.sql` |
| Top 10 Countries by Deaths | Check `02_cases_analysis.sql` |
| Cases & Deaths by Continent | Check `03_continent_analysis.sql` |
| Total Vaccinations Worldwide | Check `04_vaccination.sql` |
| Top 10 Vaccinated Countries | Check `04_vaccination.sql` |
| Recovery Rate | Check `05_advanced_insights.sql` |
| Cases Growth Trend | Check `05_advanced_insights.sql` |
| Vaccination vs Cases Trend | Check `05_advanced_insights.sql` |

> ⚡ All outputs are generated directly from SQL queries and can be exported as CSV for further analysis.

---


## How to Use

1. Clone the repository:
```bash
git clone https://github.com/ahmermehmood7/COVID-19_SQL_Project.git

Open PostgreSQL and run Table_creation.sql to create the table and import the CSV dataset.

Execute SQL queries in order:

01_basic_analysis.sql → Basic metrics

02_cases_analysis.sql → Worldwide insights

03_continent_analysis.sql → Continent-wise analysis

04_vaccination.sql → Vaccination analysis

05_advanced_insights.sql → Advanced trends and insights

Export results as CSV if needed for reporting.


Project Highlights

Complete PostgreSQL-based analysis, from basic to advanced queries

Organized folder structure for easy navigation

Dataset is realistic and updated

Fully reproducible for learning or demonstration purposes

No visualization tools required, purely SQL-driven

GitHub Repository

https://github.com/ahmermehmood7/COVID-19_SQL_Project



Author

Ahmer Mehmood

GitHub: @ahmermehmood7

Portfolio: https://datascienceportfol.io/ahmermehmoodzz7
GitHub: [@ahmermehmood7](https://github.com/ahmermehmood7)  
Portfolio: [https://datascienceportfol.io/ahmermehmoodzz7](https://datascienceportfol.io/ahmermehmoodzz7)


