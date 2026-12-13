# Project Overview --- Ride-Sharing App Usage and Driver Metrics

## 1. Project Overview

**Project:** Ride-Sharing App Usage and Driver Metrics\
**Project Type:** End-to-end Data Analytics\
**Tools:** Microsoft Excel, MySQL, and Microsoft Power BI

This is an open-ended, practical analytics project based on a synthetic
ride-sharing platform dataset. The platform operates across multiple
cities and generates operational data related to rides, users, drivers,
payments, and customer support.

The project follows one connected analytics workflow:

**Raw Data → Data Understanding → Cleaning & Transformation → Excel
Analysis → SQL Analysis → Power BI → Business Insights &
Recommendations**

The objective is not simply to calculate metrics or create charts. It is
to understand business questions, inspect and prepare data, select
suitable analytical methods, validate findings across tools, and
communicate evidence-based recommendations.

## 2. Business Context

The company wants to understand customer behavior, driver performance,
ride performance, revenue, payment behavior, promotional campaigns,
support issues, city-level performance, vehicle performance, and
customer engagement and retention.

Different teams use this information: - **Operations:** Improve driver
utilization and service availability. - **Customer teams:** Understand
customer activity and reduce complaints. - **Finance:** Monitor revenue,
fares, payment behavior, and payment reliability. - **Marketing:**
Evaluate promotions, referrals, and customer engagement. -
**Management:** Identify high-performing cities, drivers, and customer
segments.

## 3. Project Objectives

The project aims to: 1. Understand the structure and meaning of the
supplied datasets. 2. Identify data-quality issues and inconsistencies.
3. Perform required data cleaning and transformation. 4. Solve
analytical problems using Excel and generate initial findings. 5. Solve
relational and advanced analytical problems using SQL. 6. Build an
analytical data model in Power BI. 7. Create calculated columns,
measures, KPIs, and visualizations. 8. Validate important metrics and
findings across tools. 9. Analyze business problems using multiple
analytical techniques. 10. Present meaningful insights and practical
recommendations.

## 4. Dataset Description

The supplied workbook contains five core operational datasets. The
following are the approximate source record counts stated in the project
brief.

  ------------------------------------------------------------------------
  Dataset                Approx. Records Key Identifier   Purpose / Main
                                                          Fields
  ---------------- --------------------- ---------------- ----------------
  Rides                            5,200 RideID           Ride activity:
                                                          dates, users,
                                                          drivers,
                                                          locations,
                                                          distance,
                                                          duration, fare,
                                                          tip, rating,
                                                          payment method,
                                                          and status

  Drivers                            320 DriverID         Driver profile
                                                          and performance:
                                                          join date, city,
                                                          vehicle type,
                                                          total rides,
                                                          average rating,
                                                          and active
                                                          status

  Users                            1,200 UserID           Customer profile
                                                          and engagement:
                                                          join date, city,
                                                          referral usage,
                                                          and total rides

  Payments                         2,200 PaymentID        Payment
                                                          transactions:
                                                          ride reference,
                                                          amount, payment
                                                          date, method,
                                                          promotion usage,
                                                          and payment
                                                          status

  SupportTickets                     240 TicketID         Customer support
                                                          activity:
                                                          user/ride
                                                          reference, issue
                                                          type, ticket
                                                          dates, and
                                                          ticket status
  ------------------------------------------------------------------------

Actual imported or analyzed row counts may differ from these source
counts. Any differences should be documented and considered when
interpreting results.

## 5. Project Workflow

The stages form one connected pipeline; Excel, SQL, and Power BI are not
intended to be treated as unrelated assignments.

### Stage 1 --- Data Understanding, Cleaning & Transformation

Inspect all five tables and check for: - Missing or null values -
Duplicate records and duplicate identifiers - Incorrect or inconsistent
data types - Date-formatting issues - Numeric fields stored in
unsuitable formats - Inconsistent text or category values - Unusual
values and potential outliers - Relationship and matching issues between
tables

Document important assumptions and reuse the cleaned or transformed
working data in later stages.

### Stage 2 --- Excel Analysis

Excel is used for preparation, exploration, validation, and initial
analysis. The assigned problem areas include: - Ride revenue using fare
and tip - Fare earned per kilometre - Low-rated ride identification -
Revenue by payment channel - Rating data-quality checks - Connecting
ride and driver information - Duplicate customer identification -
Successful promotional transactions - Customer name standardization and
customer identifiers - Ride recency and customer tenure - Vehicle
revenue comparison - City- and vehicle-level tip analysis - Driver ride
activity - Customer rating distribution - Promotional versus
non-promotional revenue - Conditional formatting for low ratings, fare
distribution, ride duration, duplicate records, and high-tip rides

At the Excel insight checkpoint, record at least five useful
observations, support them with numbers or comparisons where possible,
identify data-quality issues, and note findings to validate in SQL.

### Stage 3 --- SQL Analysis

SQL is used for relational and business-focused analysis. The project
brief includes 21 questions, covering: 1. Users who joined in 2024 and
used a referral. 2. Completed Wallet rides over 30 km. 3. Ride count per
driver. 4. Drivers with no completed rides in the last 60 days. 5.
Unresolved support tickets with user, ride, date, and issue details. 6.
Average fare by vehicle type. 7. Completed rides by payment method per
city. 8. Average distance and duration per driver. 9. Drivers with the
highest average tip-to-fare ratio. 10. Support-ticket count by issue
type and city. 11. Users who submitted support tickets but never tipped.
12. Drivers whose monthly average rating increased over the past three
months. 13. Top three cities by total revenue. 14. Driver ride counts
within their home city. 15. Most common vehicle type among drivers with
more than 1,000 rides. 16. Users with more than five rides but no
successful payment records. 17. Drivers with the highest average fare
per minute for rides over 10 km.

The remaining SQL questions in the project script should be consulted
for the exact query wording and logic. The SQL insight checkpoint asks
for at least five SQL-based observations and comparison with relevant
Excel findings. Differences should be investigated through data
preparation, joins, filters, aggregation logic, or assumptions.

### Stage 4 --- Power BI Analysis

Power BI is used for data modeling, DAX calculations, KPIs, interactive
analysis, visualization, and business storytelling.

The project brief asks for: - A suitable model for Rides, Users,
Drivers, Payments, and SupportTickets - Correct handling of multiple
payments or support tickets associated with a ride - Clean data types
and transformations - DAX measures and calculated fields - KPI cards and
interactive visuals - Validation of selected Excel and SQL findings

The dashboard developed for this project includes these KPI cards: -
Total Rides - Completed Rides - Cancelled Rides - Total Revenue -
Average Rating - Average Fare

It also includes these visualizations: - Monthly Ride Trend - Top
Drivers by Rides - Revenue by Vehicle Type - Ride Distribution by
Payment Method - Revenue by City - Average Rating by Vehicle Type -
Support Tickets by Issue Type - Ride Status Distribution

Interactive controls: - City slicer - Vehicle Type slicer - Payment
Method slicer - Reset Filters button

### Stage 5 --- Business Questions

The final stage connects analysis to business decisions. The project
brief asks questions across these areas: - Identify top-performing
drivers using ratings, cancellation rate, and ride volume. - Investigate
routes with unusually high ride duration. - Analyze promotional usage
against ride frequency and tip amount. - Compare recently joined drivers
with average driver performance. - Identify users whose ride frequency
has dropped. - Compare payment methods by failure rates and
payment-related support issues. - Investigate unusual cancelled-ride or
promotional-use patterns. - Identify cities and time slots that may need
more driver availability. - Find cities with high revenue per user and
low support complaints. - Compare frequent users with other customer
segments. - Compare revenue per kilometre and user ratings by vehicle
type. - Identify support issues that remain unresolved or take longer to
resolve. - Compare referred and non-referred users.

Conclusions must be supported by the available data. If the data cannot
answer a question reliably, state the limitation rather than assuming an
answer.

## 6. Business Insight Expectations

For each major business problem, document: 1. **Observation** --- What
did the analysis reveal? 2. **Evidence** --- Which numbers, percentages,
comparisons, or trends support it? 3. **Possible Explanation** --- What
could be causing the pattern? 4. **Business Impact** --- Why does the
finding matter? 5. **Recommendation** --- What action could the company
consider? 6. **Limitation / Assumption** --- What cannot be concluded
confidently from the available data?

## 7. Data Notes and Limitations

This is a synthetic practice dataset created for learning Data Analytics
concepts. It is not a production-ready ride-sharing database or a
perfect representation of real-world operations.

The project brief notes that: - Some values and relationships may be
simplified or intentionally synthetic. - Data-quality issues may be
present for practice. - Some questions target specific Excel, SQL, Power
BI, or analytical concepts. - Some business scenarios may not perfectly
match the available fields. - The original dataset should not be changed
simply to make it look more realistic. - Assumptions should be stated
clearly whenever a question requires one.

During analysis, document any observed import-count differences,
duplicate identifiers, unusual values, missing relationships, or
incomplete records. These may affect joins, totals, averages, and
conclusions.

## 8. Analyst Guidelines

-   Understand the business context before choosing calculations or
    visuals.
-   Do not create visuals simply because a column exists.
-   Do not blindly join all tables; understand the grain of each table
    first.
-   Define every important KPI and its calculation logic.
-   Do not report a pattern without explaining why it matters.
-   Use Excel for preparation, validation, and exploration.
-   Use SQL for relational and advanced analysis.
-   Use Power BI for reusable reporting and business storytelling.
-   Validate important metrics across tools.
-   Clearly state assumptions and limitations.

## 9. Final Deliverables

The consolidated project is intended to include: - Cleaned/transformed
working data or documented transformation steps - An Excel workbook
containing completed Excel problems and relevant analysis - At least
five meaningful Excel findings - SQL queries and relevant outputs - At
least five SQL findings, including validation or extension of Excel
findings - A Power BI report containing the model, transformations, DAX,
visuals, slicers, and dashboard analysis - Business-problem analysis
connecting Excel, SQL, and Power BI - An executive summary with the top
five findings and top three recommendations

## 10. Repository Structure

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
├── README.md
└── PROJECT_OVERVIEW.md
```

Update the filenames above if the actual files in the repository use
different names.

## 11. How to Explore the Project

1.  Review the datasets in `Dataset/`.
2.  Open the Excel workbook in `Excel-Analysis/`.
3.  Open and run the SQL script in `SQL-Analysis/` against the
    corresponding database tables.
4.  Read `SQL_Analysis_Insights.md` for documented SQL findings and
    limitations.
5.  Open the `.pbix` file in Power BI Desktop to explore the dashboard,
    slicers, and reset control.
6.  Review the screenshots in `Screenshots/`.

## 12. Author

**Ajeet Yadav**\
B.Tech --- Computer Science & Engineering (Data Science)

-   GitHub: https://github.com/yadavajeet6079
-   LinkedIn: https://linkedin.com/in/ajeet-yadav-0009yadav
-   Portfolio: https://yadavajeet6079.github.io/portfolio

------------------------------------------------------------------------

*This document summarizes the project brief and the workflow followed
for this portfolio project. Findings should always be interpreted in
light of the documented data limitations.*
