# Hospital Management System Analysis

## Objective
To analyze hospital operations, patient outcomes, and staff performance to identify areas for improvement in patient care and operational efficiency.

## Data Sources
Synthetic data generated using Python to simulate:
- Patient admissions and demographics
- Medical staff information and roles
- Appointment scheduling and outcomes
- Treatment costs and insurance information

## Tools Used
- **Python (Pandas, NumPy):** For synthetic data generation
- **MySQL:** For data cleaning and transformation
- **Power BI:** For data visualization and dashboard creation

## Key Insights
- Identified variations in average length of stay across departments
- Found correlation between certain conditions and readmission rates
- Analyzed staff workload distribution and overtime patterns
- Discovered trends in appointment no-show rates by day of week

## Dashboard Features
- Interactive filters for date range, department, and patient condition
- Key performance indicators for hospital operations
- Visualizations of patient demographics and treatment outcomes
- Staff performance and workload analysis

## Files
- `scripts/01_data_generation.ipynb` - Python script for synthetic data generation
- `sql_scripts/01_data_cleaning.sql` - SQL scripts for data cleaning
- `powerbi/hospital_dashboard.pbix` - Power BI dashboard file
- `data/raw/` - Raw CSV files
- `data/processed/` - Cleaned data exported from MySQL
