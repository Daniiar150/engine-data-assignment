# Engine Data Assignment
## Overview
This project implements a simple data pipeline using the medallion architecture (Bronze, Silver, Gold) to analyze engine failures while ensuring data consistency.
The goal is to transform raw engine data into a clean and business-ready dataset that can be used by analysts to generate insights.
## Data Source
- `source_data.csv`
## Bronze Layer
- Raw data ingestion from the source file
- Contains all original records and columns without modification
## Silver Layer
- Cleaned and validated data
- Removed records with missing values
- Filtered invalid values based on defined constraints:
  - `issue_type` must be one of: `'typical'`, `'atypical'`, `'non-related'`, `'non-symptomatic'`
  - `past_dmg`, `full_load_issues`, and `breakdown` must be `0` or `1`
  - `resting_analysis_results` must be `0`, `1`, or `2`
- Renamed columns for better readability
- Column `op_set_2` was excluded because it contained only null values and did not provide useful information
## Gold Layer
- Business-ready dataset
- Includes only records that passed all input validations
- Applies the business rule:
  - `operating_hours <= 120000`
- Prepared for analytical use
## Dashboard
Simple visualizations were created in Databricks to support analysis, including:
- Breakdown distribution
- Issue type distribution
## How to Run
1. Upload `source_data.csv` into Databricks
2. Create a table named `source_data`
3. Run the SQL script step by step
4. This will generate:
   - `bronze_level`
   - `silver_level`
   - `gold_level`
## Notes and Assumptions
- The dataset used `high_breakdown_risk`, which was treated as `breakdown`
- `issue_type` values were provided as strings instead of numeric codes
- `op_set_2` was excluded because it contained only null values
- SQL was used for all transformations
## Technologies Used
- SQL
- Databricks
