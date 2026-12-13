/*
===============================================================================
PROJECT : Ride-Sharing Data Analysis
DATABASE: ride_sharing_analysis
TOOL    : MySQL 8.0+
FILE    : 21 SQL Analysis Queries

NOTES
1. Run this script after importing the project tables into the database.
2. Some CSV headers contain a UTF-8 BOM. The affected column names are
   referenced exactly as imported: `ï»¿RideID` and `ï»¿DriverID`.
3. RideDate and JoinDate are text values in the format DD-Mon-YYYY.
   STR_TO_DATE() is used wherever date calculations are required.
4. Rides.Fare is stored as text, so it is converted to DECIMAL for calculations.
5. Rides does not contain a separate City column. Start_Location is used as
   the city proxy for city-level ride analysis. Drivers.City represents the
   driver's home city.
6. Payments imported into SQL contained 1,994 rows, compared with 2,200 rows
   in the source workbook. Queries involving Payments use the imported rows.
7. Q15 returning zero rows is a valid result for the imported dataset.
===============================================================================
*/

USE ride_sharing_analysis;


-- ============================================================================
-- Q01. Find users who joined in 2024 and used a referral
-- ============================================================================
SELECT *
FROM Users
WHERE YEAR(STR_TO_DATE(JoinDate, '%d-%b-%Y')) = 2024
  AND ReferralUsed = 'Yes';


-- ============================================================================
-- Q02. Rides over 30 km, paid by Wallet, and completed successfully
-- ============================================================================
SELECT *
FROM Rides
WHERE Distance_km > 30
  AND PaymentMethod = 'Wallet'
  AND Status = 'Completed';


-- ============================================================================
-- Q03. Count the number of rides per driver
-- ============================================================================
SELECT
    DriverID,
    COUNT(*) AS Total_Rides
FROM Rides
GROUP BY DriverID
ORDER BY Total_Rides DESC;


-- ============================================================================
-- Q04. Drivers with no completed rides in the latest 60-day period
-- The reference date is the latest RideDate available in the Rides table.
-- ============================================================================
SELECT
    d.`ï»¿DriverID` AS DriverID
FROM Drivers AS d
WHERE NOT EXISTS (
    SELECT 1
    FROM Rides AS r
    WHERE r.DriverID = d.`ï»¿DriverID`
      AND r.Status = 'Completed'
      AND STR_TO_DATE(r.RideDate, '%d-%b-%Y') >= (
          SELECT DATE_SUB(
              MAX(STR_TO_DATE(RideDate, '%d-%b-%Y')),
              INTERVAL 60 DAY
          )
          FROM Rides
      )
);


-- ============================================================================
-- Q05. Unresolved support tickets with user name, ride date, and issue type
-- LEFT JOIN keeps tickets even when a matching master record is unavailable.
-- ============================================================================
SELECT
    s.UserID,
    u.UserName,
    r.RideDate,
    s.IssueType,
    s.Status
FROM SupportTickets AS s
LEFT JOIN Users AS u
    ON s.UserID = u.UserID
LEFT JOIN Rides AS r
    ON s.RideID = r.`ï»¿RideID`
WHERE s.Status <> 'Resolved';


-- ============================================================================
-- Q06. Average fare by vehicle type
-- ============================================================================
SELECT
    d.VehicleType,
    ROUND(AVG(CAST(r.Fare AS DECIMAL(10,2))), 2) AS Average_Fare
FROM Rides AS r
JOIN Drivers AS d
    ON r.DriverID = d.`ï»¿DriverID`
GROUP BY d.VehicleType
ORDER BY Average_Fare DESC;


-- ============================================================================
-- Q07. Completed rides by payment method and city
-- Start_Location is used as the city proxy because Rides has no City column.
-- ============================================================================
SELECT
    Start_Location AS City,
    PaymentMethod,
    COUNT(*) AS Total_Completed_Rides
FROM Rides
WHERE Status = 'Completed'
GROUP BY Start_Location, PaymentMethod
ORDER BY City, Total_Completed_Rides DESC;


-- ============================================================================
-- Q08. Average distance and duration per driver
-- ============================================================================
SELECT
    DriverID,
    ROUND(AVG(Distance_km), 2) AS Average_Distance_Km,
    ROUND(AVG(Duration_min), 2) AS Average_Duration_Min
FROM Rides
GROUP BY DriverID
ORDER BY Average_Distance_Km DESC;


-- ============================================================================
-- Q09. Top 10 drivers by average tip-to-fare ratio
-- ============================================================================
SELECT
    DriverID,
    ROUND(
        AVG(
            Tip / NULLIF(CAST(Fare AS DECIMAL(10,2)), 0)
        ) * 100,
        2
    ) AS Average_Tip_Fare_Ratio_Percent
FROM Rides
WHERE Fare IS NOT NULL
  AND Tip IS NOT NULL
  AND CAST(Fare AS DECIMAL(10,2)) > 0
GROUP BY DriverID
ORDER BY Average_Tip_Fare_Ratio_Percent DESC
LIMIT 10;


-- ============================================================================
-- Q10. Support ticket count by issue type and city
-- Start_Location is used as the city proxy.
-- ============================================================================
SELECT
    r.Start_Location AS City,
    s.IssueType,
    COUNT(*) AS Total_Tickets
FROM SupportTickets AS s
JOIN Rides AS r
    ON s.RideID = r.`ï»¿RideID`
GROUP BY r.Start_Location, s.IssueType
ORDER BY City, Total_Tickets DESC;


-- ============================================================================
-- Q11. Rank drivers within each city by completed ride count
-- ============================================================================
SELECT
    Start_Location AS City,
    DriverID,
    COUNT(*) AS Total_Rides,
    RANK() OVER (
        PARTITION BY Start_Location
        ORDER BY COUNT(*) DESC
    ) AS Driver_Rank
FROM Rides
WHERE Status = 'Completed'
GROUP BY Start_Location, DriverID
ORDER BY City, Driver_Rank;


-- ============================================================================
-- Q12. Cumulative fare revenue per user ordered by ride date
-- RideID is included as a tie-breaker when dates are the same.
-- ============================================================================
SELECT
    r.UserID,
    r.`ï»¿RideID` AS RideID,
    STR_TO_DATE(r.RideDate, '%d-%b-%Y') AS Ride_Date,
    CAST(r.Fare AS DECIMAL(10,2)) AS Fare,
    SUM(CAST(r.Fare AS DECIMAL(10,2))) OVER (
        PARTITION BY r.UserID
        ORDER BY
            STR_TO_DATE(r.RideDate, '%d-%b-%Y'),
            r.`ï»¿RideID`
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS Cumulative_Revenue
FROM Rides AS r
ORDER BY r.UserID, Ride_Date, RideID;


-- ============================================================================
-- Q13. Last ride date for each user
-- ============================================================================
SELECT
    UserID,
    MAX(STR_TO_DATE(RideDate, '%d-%b-%Y')) AS Last_Ride_Date
FROM Rides
GROUP BY UserID
ORDER BY UserID;


-- ============================================================================
-- Q14. Running average fare per user up to each ride
-- ============================================================================
SELECT
    r.UserID,
    r.`ï»¿RideID` AS RideID,
    STR_TO_DATE(r.RideDate, '%d-%b-%Y') AS Ride_Date,
    CAST(r.Fare AS DECIMAL(10,2)) AS Fare,
    ROUND(
        AVG(CAST(r.Fare AS DECIMAL(10,2))) OVER (
            PARTITION BY r.UserID
            ORDER BY
                STR_TO_DATE(r.RideDate, '%d-%b-%Y'),
                r.`ï»¿RideID`
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ),
        2
    ) AS Average_Fare_Till_Date
FROM Rides AS r
ORDER BY r.UserID, Ride_Date, RideID;


-- ============================================================================
-- Q15. Users who submitted support tickets but never tipped on any ride
-- A zero-row result means every ticket-submitting user has at least one tip.
-- ============================================================================
SELECT DISTINCT
    s.UserID
FROM SupportTickets AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM Rides AS r
    WHERE r.UserID = s.UserID
      AND r.Tip > 0
)
ORDER BY s.UserID;


-- ============================================================================
-- Q16. Drivers with strictly increasing average ratings over the latest
--      three calendar months represented in the Rides table
-- ============================================================================
WITH Monthly_Ratings AS (
    SELECT
        DriverID,
        DATE_FORMAT(
            STR_TO_DATE(RideDate, '%d-%b-%Y'),
            '%Y-%m-01'
        ) AS Ride_Month,
        AVG(Rating) AS Avg_Monthly_Rating
    FROM Rides
    WHERE Rating IS NOT NULL
    GROUP BY
        DriverID,
        DATE_FORMAT(
            STR_TO_DATE(RideDate, '%d-%b-%Y'),
            '%Y-%m-01'
        )
),
Latest_Month AS (
    SELECT
        MAX(STR_TO_DATE(RideDate, '%d-%b-%Y')) AS Max_Date
    FROM Rides
),
Recent_Three_Months AS (
    SELECT
        m.DriverID,
        m.Ride_Month,
        m.Avg_Monthly_Rating
    FROM Monthly_Ratings AS m
    CROSS JOIN Latest_Month AS l
    WHERE STR_TO_DATE(m.Ride_Month, '%Y-%m-%d')
        BETWEEN DATE_SUB(
            DATE_SUB(l.Max_Date, INTERVAL DAYOFMONTH(l.Max_Date) - 1 DAY),
            INTERVAL 2 MONTH
        )
        AND l.Max_Date
)
SELECT
    DriverID,
    ROUND(MAX(CASE
        WHEN Ride_Month = DATE_FORMAT(
            DATE_SUB((SELECT Max_Date FROM Latest_Month), INTERVAL 2 MONTH),
            '%Y-%m-01'
        )
        THEN Avg_Monthly_Rating
    END), 2) AS First_Month_Rating,
    ROUND(MAX(CASE
        WHEN Ride_Month = DATE_FORMAT(
            DATE_SUB((SELECT Max_Date FROM Latest_Month), INTERVAL 1 MONTH),
            '%Y-%m-01'
        )
        THEN Avg_Monthly_Rating
    END), 2) AS Second_Month_Rating,
    ROUND(MAX(CASE
        WHEN Ride_Month = DATE_FORMAT(
            (SELECT Max_Date FROM Latest_Month),
            '%Y-%m-01'
        )
        THEN Avg_Monthly_Rating
    END), 2) AS Third_Month_Rating
FROM Recent_Three_Months
GROUP BY DriverID
HAVING COUNT(DISTINCT Ride_Month) = 3
   AND First_Month_Rating < Second_Month_Rating
   AND Second_Month_Rating < Third_Month_Rating
ORDER BY DriverID;


-- ============================================================================
-- Q17. Top 3 cities by total completed-ride revenue (using a subquery)
-- Start_Location is used as the city proxy.
-- ============================================================================
SELECT
    City,
    Total_Revenue
FROM (
    SELECT
        Start_Location AS City,
        SUM(CAST(Fare AS DECIMAL(10,2))) AS Total_Revenue
    FROM Rides
    WHERE Status = 'Completed'
    GROUP BY Start_Location
) AS City_Revenue
ORDER BY Total_Revenue DESC
LIMIT 3;


-- ============================================================================
-- Q18. Count completed rides taken by each driver in their home city
-- Drivers.City is the home city; Rides.Start_Location is the ride city proxy.
-- LEFT JOIN retains drivers with zero matching rides.
-- ============================================================================
SELECT
    d.`ï»¿DriverID` AS DriverID,
    d.City AS Home_City,
    COUNT(r.`ï»¿RideID`) AS Same_City_Completed_Rides
FROM Drivers AS d
LEFT JOIN Rides AS r
    ON r.DriverID = d.`ï»¿DriverID`
   AND r.Status = 'Completed'
   AND r.Start_Location = d.City
GROUP BY d.`ï»¿DriverID`, d.City
ORDER BY Same_City_Completed_Rides DESC;


-- ============================================================================
-- Q19. Most common vehicle type among drivers with more than 1,000 rides
-- Uses Drivers.TotalRides as the driver's ride-count field.
-- ============================================================================
SELECT
    VehicleType,
    COUNT(*) AS Driver_Count
FROM Drivers
WHERE TotalRides > 1000
GROUP BY VehicleType
ORDER BY Driver_Count DESC
LIMIT 1;


-- ============================================================================
-- Q20. Users with more than 5 rides and no successful payment on any ride
-- Payment results reflect the 1,994 rows imported into the SQL database.
-- ============================================================================
SELECT
    r.UserID,
    COUNT(*) AS Total_Rides
FROM Rides AS r
GROUP BY r.UserID
HAVING COUNT(*) > 5
   AND NOT EXISTS (
       SELECT 1
       FROM Rides AS r2
       JOIN Payments AS p
           ON p.RideID = r2.`ï»¿RideID`
       WHERE r2.UserID = r.UserID
         AND p.Status = 'Success'
   )
ORDER BY r.UserID;


-- ============================================================================
-- Q21. Top 10 drivers by average fare per minute for rides over 10 km
-- ============================================================================
SELECT
    DriverID,
    ROUND(
        AVG(
            CAST(Fare AS DECIMAL(10,2)) /
            NULLIF(Duration_min, 0)
        ),
        2
    ) AS Avg_Fare_Per_Minute
FROM Rides
WHERE Distance_km > 10
  AND Duration_min > 0
GROUP BY DriverID
ORDER BY Avg_Fare_Per_Minute DESC
LIMIT 10;


-- ============================================================================
-- END OF 21 SQL QUERIES
-- ============================================================================
