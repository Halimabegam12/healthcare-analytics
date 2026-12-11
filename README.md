# Healthcare Operations and Billing Analytics

An end-to-end data analysis project on hospital admissions and billing, built with **Python (Google Colab), MySQL and Power BI**.

## Problem statement
Understand how billing, length of stay, admissions and test results vary across medical conditions, insurers, admission types and age groups, and present the findings in an interactive dashboard.

## Dataset
- Kaggle "Healthcare Dataset" (55,500 rows, 15 columns)
- **Note:** this is a synthetic dataset, so values are spread very evenly across groups. The project demonstrates the analysis workflow rather than real hospital conclusions.

## Tools
| Stage | Tool |
|---|---|
| Cleaning and EDA | Python (pandas, matplotlib) in Google Colab |
| Business queries | MySQL Workbench |
| Dashboard | Power BI |

## Data cleaning
- Removed 534 duplicate rows
- Removed 106 rows with negative billing amounts (0.19%)
- Standardised name and doctor text, fixed trailing commas in hospital names
- Converted date columns to datetime
- Created new columns: Length of Stay, Admission Year, Admission Month, Age Group
- Final dataset: **54,860 rows, 19 columns**

## Business questions answered
1. Which medical condition has the highest average billing?
2. Does admission type affect length of stay?
3. What is the monthly admissions trend?
4. How does billing differ across insurance providers?
5. How are conditions spread across age groups?
6. What share of test results are Normal, Abnormal or Inconclusive per condition?

All six were answered in both Python and SQL, and the results matched exactly.

## Key findings
- Average billing is almost uniform across conditions (~25.2K to 25.9K, a gap of only ~2.6%). Obesity is highest and Cancer lowest.
- Average length of stay is nearly identical across Emergency (15.58), Elective (15.51) and Urgent (15.41) admissions.
- Monthly admissions are stable at roughly 860 to 990. May 2019 and May 2024 look low only because they are partial months (data runs 8 May 2019 to 7 May 2024).
- Cigna has the highest total billing (~284.3M) because of higher patient volume, not higher average bills.
- 65+ is the largest age group (~29% of patients), and conditions are evenly spread within each age group.
- Test results split roughly 33% each across Normal, Abnormal and Inconclusive for every condition.

## Dashboard
A 3-page Power BI dashboard:
1. **Overview:** KPI cards, slicers, billing by condition, monthly admissions, billing by insurer, patients by age group
2. **Patient and clinical analysis:** age group vs condition, gender split, test results, medication usage, test result and emergency admission KPIs
3. **Billing and operations:** billing KPIs, insurer comparison, billing bands, admission type vs average stay and monthly billing trend
![Dashboard overview](dashboard/dashboard_overview.png)

Open `dashboard/Healthcare_dashboard.pdf` for a quick preview, or the `.pbix` file in Power BI Desktop.

## Repository structure
```
healthcare-analytics/
├── data/        raw and cleaned CSV files
├── sql/         MySQL table setup and business queries
├── notebook/    Colab notebook (cleaning and EDA)
├── dashboard/   Power BI file and PDF export
└── README.md
```

## How to reproduce
1. Run the notebook in `notebook/` to clean the raw data
2. Run `sql/healthcare_queries.sql` in MySQL Workbench to create the table, load the cleaned CSV and run the queries
3. Open the `.pbix` file in Power BI Desktop

## Author
Halima Begam
