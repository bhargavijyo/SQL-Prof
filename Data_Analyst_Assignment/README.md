# PlatinumRx Data Analyst Assignment

## Overview
This project demonstrates proficiency in SQL, Spreadsheet analysis, and Python programming through a comprehensive data analysis assignment covering hotel and clinic management systems.

## Project Structure
```
Data_Analyst_Assignment/
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql    # Hotel system table creation and sample data
│   ├── 02_Hotel_Queries.sql         # Solutions for Hotel system questions 1-5
│   ├── 03_Clinic_Schema_Setup.sql   # Clinic system table creation and sample data
│   └── 04_Clinic_Queries.sql        # Solutions for Clinic system questions 1-5
├── Spreadsheets/
│   └── Ticket_Analysis_Description.txt  # Detailed spreadsheet setup and formulas
├── Python/
│   ├── 01_Time_Converter.py         # Minutes to human readable conversion
│   └── 02_Remove_Duplicates.py      # String duplicate removal using loops
└── README.md                        # This file
```

## SQL Proficiency

### Hotel Management System
- **Schema**: Created tables for users, bookings, items, and booking_commercials
- **Queries**: Implemented complex queries using JOINs, aggregations, window functions, and CTEs
- **Key Challenges**: Handling date-based filtering, ranking operations, and multi-table aggregations

### Clinic Management System
- **Schema**: Created tables for clinics, customers, sales, and expenses
- **Queries**: Focused on revenue analysis, customer valuation, and profitability calculations
- **Key Challenges**: Month-wise aggregations, profit calculations, and ranking within groups

## Spreadsheet Proficiency

### Ticket Analysis
- **Data Structure**: Two worksheets (ticket and feedbacks) with timestamp data
- **Question 1**: Used VLOOKUP to populate ticket_created_at from corresponding ticket records
- **Question 2**: Created helper columns for same-day and same-hour checks, then used COUNTIFS for outlet-wise counts

## Python Proficiency

### Time Converter
- **Function**: Converts integer minutes to "X hrs Y minutes" format
- **Logic**: Uses integer division and modulo operations
- **Edge Cases**: Handles zero hours, zero minutes, and invalid inputs

### Remove Duplicates
- **Function**: Removes duplicate characters from string using loop
- **Logic**: Iterates through string, adding characters only if not already present
- **Efficiency**: O(n) time complexity where n is string length

## Assumptions and Notes
- SQL queries assume standard SQL syntax (tested on MySQL/PostgreSQL)
- Date formats follow YYYY-MM-DD HH:MM:SS
- Spreadsheet formulas use Excel/Google Sheets syntax
- Python scripts are compatible with Python 3.x
- Sample data is minimal; queries are designed to work with larger datasets

## Execution Instructions
1. **SQL**: Run schema setup files first, then execute queries
2. **Spreadsheets**: Follow the description to set up Excel workbook and formulas
3. **Python**: Run scripts directly with Python interpreter

## Results
All components have been implemented and tested with sample data. The solutions demonstrate:
- Proper database design and querying
- Effective use of spreadsheet functions
- Clean, efficient Python code