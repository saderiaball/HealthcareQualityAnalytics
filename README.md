# Healthcare Quality and Provider Performance Analytics

## Project Overview
This project analyzes preventive healthcare screening compliance using a synthetic 2025 healthcare dataset. The objective is to evaluate provider performance, identify open care gaps, assess monthly screening trends, and develop actionable recommendations to improve healthcare quality outcomes.

## Tools and Technologies
- Microsoft Excel
- MySQL
- MySQL Workbench
- PivotTables and PivotCharts
- Data Visualization
- GitHub

## Dashboard Preview

![Healthcare Analytics Dashboard](Healthcare_Dashboard.png)

## Dataset Overview

| Metric | Value |
|---|---:|
| Total Screening Records | 6,925 |
| Unique Patients | 2,000 |
| Providers | 5 |
| Screening Measures | 7 |
| Reporting Period | 2025 |

The dataset is entirely synthetic and contains no real patient information.

## Project Objectives
- Evaluate overall preventive screening compliance.
- Compare performance across healthcare providers.
- Identify underperforming screening measures.
- Analyze monthly compliance trends.
- Identify open care gaps requiring patient outreach.
- Develop data-driven recommendations.

## Methodology

### Excel Analysis
- Data cleaning and validation
- PivotTable analysis
- KPI calculations
- Provider performance analysis
- Screening measure analysis
- Monthly trend analysis
- Dashboard development

### SQL Analysis
- Aggregate functions
- Conditional aggregation using CASE WHEN
- GROUP BY and ORDER BY
- DISTINCT counts
- Date functions
- Compliance rate calculations
- Patient outreach identification
- Cross-validation of Excel and SQL results

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Screenings | 6,925 |
| Completed Screenings | 5,141 |
| Open Care Gaps | 1,784 |
| Overall Completion Rate | 74.24% |
| Open Care Gap Rate | 25.76% |

## Key Findings

### Provider Performance
- Provider A achieved the highest completion rate at 83.28%.
- Provider E recorded the lowest completion rate at 64.90%.
- The difference between the highest and lowest performing providers was 18.38 percentage points.

### Screening Measure Performance
- Annual Wellness Visits achieved the highest completion rate at 79.30%.
- Microalbumin screenings recorded the lowest completion rate at 68.88%.
- Colonoscopy screenings accounted for 517 open care gaps.

### Monthly Performance
- January recorded a completion rate of 67.46%.
- December recorded a completion rate of 78.10%.
- Completion rates increased by 10.64 percentage points between January and December due-month groups.

### Priority Care Gaps
- Provider E's colonoscopy screenings accounted for 136 open care gaps, representing a priority opportunity for targeted outreach.

## Business Recommendations
- Implement targeted patient outreach for incomplete screenings.
- Investigate workflow differences between high- and low-performing providers.
- Prioritize colonoscopy outreach due to its high volume of open care gaps.
- Evaluate potential barriers to Microalbumin screening completion.
- Investigate factors associated with stronger screening performance across monthly due-date groups.
- Monitor provider and screening performance regularly.

## Repository Files

| File | Description |
|---|---|
| HealthcareQualityAnalytics.xlsx | Excel analysis and dashboard |
| Healthcare_Quality_Analysis.sql | Documented SQL analytical queries |
| Healthcare_Screening_Data.csv | Synthetic healthcare dataset |
| Healthcare_Dashboard.png | Dashboard preview |

## Reproducing the Analysis
1. Download the synthetic dataset.
2. Open MySQL Workbench.
3. Create the healthcare_analytics database using the opening statements in the SQL script.
4. Import the CSV into a table named screening_records using the Table Data Import Wizard.
5. Execute the remaining SQL queries.
6. Compare the results with the Excel workbook.

## Skills Demonstrated
- Data Cleaning
- Data Validation
- Exploratory Data Analysis
- SQL
- Microsoft Excel
- Dashboard Development
- Healthcare Analytics
- KPI Reporting
- Business Intelligence
- Analytical Problem-Solving
- Data Storytelling

## Author

**Saderia Ball**

BBA in Information Systems | Aspiring Data Analyst

This project was inspired by my professional experience in healthcare quality assurance, preventive care reporting, and provider performance analysis.
