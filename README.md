# Smartwatch Health Analysis

## Objective
Explore activity, sleep, stress and heart rate patterns in smartwatch data.

## Tools
Python (Pandas), SQL, Power BI

## Dashboard
![Dashboard]
(SmartWatch_Analysis/Dashboard.png.png)

## Steps
1. Cleaned the raw data in Python: handled missing values, fixed data types,
   standardised activity labels, created sleep and stress categories
2. Validated data and calculated KPIs in SQL
3. Built a dashboard in Power BI

## Key Findings
- 9,799 records from 3,634 users
- Average heart rate: 76 BPM
- Average sleep: 6.5 hours (36% of records below 6 hours)
- 38% of records are in the high stress category
- No clear relationship between stress, sleep and activity

## Limitations
Some values are unrealistic (negative sleep, very high heart rate)
and need further cleaning.
