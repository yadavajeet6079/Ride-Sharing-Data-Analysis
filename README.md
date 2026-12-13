# Ride-Sharing Data Analysis

## Project Overview

This project analyzes ride-sharing operations using **Excel, MySQL, and
Power BI**. It covers data quality checks, exploratory analysis,
SQL-based business questions, and an interactive Power BI dashboard.

The goal is to explore ride trends, revenue patterns, driver
performance, payment methods, vehicle types, ride statuses, and customer
support issues.

## Tools & Technologies

-   **Microsoft Excel** --- data inspection, cleaning checks, pivot
    analysis, and summary insights
-   **MySQL / MySQL Workbench** --- data querying and analysis using SQL
-   **Microsoft Power BI** --- data modeling, DAX measures, KPI cards,
    charts, and slicers
-   **GitHub** --- project documentation and version control

## Repository Structure

``` text
Ride-Sharing-Data-Analysis/
│
├── Dataset/
│   ├── Rides.csv
│   ├── Drivers.csv
│   ├── Users.csv
│   ├── Payments.csv
│   └── SupportTickets.csv
│
├── Excel-Analysis/
│   └── Ride_Sharing_Analysis_Completed_Visible_Gridlines.xlsx
│
├── SQL-Analysis/
│   ├── Ride_Sharing_Analysis_21_SQL_Queries.sql
│   └── SQL_Analysis_Insights.md
│
├── PowerBI-Dashboard/
│   └── Ride_Sharing_Dashboard.pbix
│
├── Screenshots/
│   ├── Dashboard.png
│   ├── Excel_Dashboard.png
│   └── SQL_Insights.png
│
└── README.md
```

> Keep the filenames in this structure consistent with the files you
> actually add to the repository. If your source datasets are in Excel
> rather than separate CSV files, include the available source files and
> update the names above.

## Project Workflow

### 1. Excel Analysis

-   Reviewed the source tables and checked data quality.
-   Examined duplicate identifiers and other data consistency issues.
-   Used Excel analysis and pivot-based summaries to explore the
    ride-sharing data.
-   Documented key observations and data limitations.

### 2. SQL Analysis

-   Imported the project tables into MySQL Workbench.
-   Wrote and executed **21 SQL queries** to answer analytical
    questions.
-   Explored ride activity, revenue, payment patterns, driver
    performance, ratings, and support tickets.
-   Documented the findings in `SQL_Analysis_Insights.md`.

### 3. Power BI Dashboard

Built an interactive dashboard containing KPI cards, charts, slicers,
and a reset button.

**KPI cards** - Total Rides - Completed Rides - Cancelled Rides - Total
Revenue - Average Rating - Average Fare

**Visualizations** - Monthly Ride Trend - Top Drivers by Rides - Revenue
by Vehicle Type - Ride Distribution by Payment Method - Revenue by
City - Average Rating by Vehicle Type - Support Tickets by Issue Type -
Ride Status Distribution

**Interactive controls** - City - Vehicle Type - Payment Method - Reset
Filters button

## Data Tables

The project uses these five subject areas:

  -----------------------------------------------------------------------
  Table                               Description
  ----------------------------------- -----------------------------------
  Rides                               Ride details, dates, locations,
                                      fares, distance, duration, ratings,
                                      and status

  Drivers                             Driver details and vehicle
                                      information

  Users                               User/customer records

  Payments                            Payment records and payment methods

  SupportTickets                      Customer support ticket details and
                                      issue types
  -----------------------------------------------------------------------

## Key Findings

Some observations from the SQL analysis include:

-   Bangalore, Chennai, and Delhi were among the leading cities by
    completed-ride revenue in the analyzed results.
-   SUV was the most common vehicle type among drivers meeting the
    analysis condition of more than 1,000 total rides.
-   Driver D532 had the highest fare-per-minute result in the examined
    rides over 10 km.
-   The support-ticket analysis showed that **Other** was the largest
    issue category in the analyzed data.
-   The analysis also identified data-quality and coverage limitations
    that should be considered before drawing business conclusions.

See `SQL-Analysis/SQL_Analysis_Insights.md` for the detailed query
findings.

## Data Quality Notes & Limitations

-   The `Users` table contains duplicate `UserID` values. Therefore, it
    was not connected directly to `Rides` in the Power BI model.
-   The Payments table import into MySQL contained **1,994 records**,
    compared with **2,200 records** in the source data. Payment-related
    SQL results may therefore be incomplete.
-   `Rides.Start_Location` was used as a city-level field for city
    analysis.
-   Some unusually high fare, distance, duration, and tip-to-fare values
    were observed. These may affect averages and totals and should be
    reviewed before operational use.
-   Findings are based on the available project data and should not be
    treated as verified real-world business performance.

## How to Explore the Project

1.  Open the Excel workbook in `Excel-Analysis/` to review the data
    checks and analysis.
2.  Open the SQL script in `SQL-Analysis/` and run the queries against
    the corresponding imported tables.
3.  Read `SQL_Analysis_Insights.md` for a summary of the SQL findings.
4.  Open the `.pbix` file in Power BI Desktop to explore the dashboard.
    Use the slicers to filter the report and the Reset Filters button to
    restore the default view.

## Author

**Ajeet Yadav**\
B.Tech --- Computer Science & Engineering (Data Science)

-   GitHub: https://github.com/yadavajeet6079
-   LinkedIn: https://linkedin.com/in/ajeet-yadav-0009yadav
-   Portfolio: https://yadavajeet6079.github.io/portfolio

------------------------------------------------------------------------

*This project was created for learning and portfolio purposes as part of
a Data Analytics skill-building journey.*
