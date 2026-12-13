# Ride-Sharing Data Analysis -- SQL Insights

## 1. Project Overview

This section highlights the key findings obtained from analysing the
ride-sharing dataset using MySQL. The analysis covers ride activity,
revenue, driver performance, customer behaviour, payment records and
support tickets.

## 2. Key SQL Findings

### 1. Top Revenue-Generating Cities

Bangalore generated the highest revenue from completed rides, with
₹66,318. Chennai followed with ₹66,012, while Delhi generated ₹65,819.

### 2. Driver Vehicle Type Analysis

SUV was the most common vehicle type among drivers whose recorded
`TotalRides` exceeded 1,000, with 56 drivers.

### 3. Fare per Minute

Driver D532 recorded the highest average fare per minute at ₹3.08 for
rides covering more than 10 km.

### 4. Payment Analysis

The analysis identified 23 users who had taken more than five rides but
had no associated successful payment record in the imported Payments
table.

### 5. Customer Support and Tipping

The query found no users who had submitted support tickets but had never
tipped on any ride. All 212 distinct support-ticket users had at least
one ride with a tip.

### 6. Driver Rating Trends

A total of 42 drivers showed a continuous increase in their monthly
average ratings over the latest three months available in the dataset.

## 3. Data Quality and Analysis Notes

-   The original Payments dataset contained 2,200 records, while 1,994
    records were imported into MySQL. Payment-related findings should
    therefore be treated as based on the imported records only.
-   The Rides table does not contain a separate City column.
    `Start_Location` was used as a city-level reference for city-based
    analysis.
-   Some calculated tip-to-fare ratios were unusually high. These values
    may require further validation.
-   Some ride distance and duration values were unusually large.
    Original values were retained rather than changed without
    verification.

## 4. Conclusion

The SQL analysis helped identify revenue patterns across cities, driver
performance trends, payment-related observations and customer support
behaviour. These findings provide a useful starting point for building
an interactive Power BI dashboard.
