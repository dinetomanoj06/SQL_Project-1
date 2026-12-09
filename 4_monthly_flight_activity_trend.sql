/*
QUERY 4
Monthly Flight Activity Trend
Business question:
How did the airline's monthly flight activity change during 2017 and 2018? Identify months with the largest increase or decrease in flight activity.

Your query should extract:
- Year
- Month
- Total flights
- Previous month's flight total
- Month-over-month change
- Percentage change
*/

WITH total_monthwise_flights AS(
    SELECT year,
        month,
        SUM(total_flights) AS total_flights_monthwise
    FROM customer_flight_activity
    GROUP BY month,
            Year
)
SELECT *,
    LAG(total_flights_monthwise) OVER(ORDER BY year,
            month) AS previous_month_total,
    total_flights_monthwise - LAG(total_flights_monthwise) OVER(ORDER BY year,
            month) AS month_over_month_change,
    ROUND((total_flights_monthwise - LAG(total_flights_monthwise) OVER(ORDER BY year,
            month)) *100.0 / LAG(total_flights_monthwise) OVER(ORDER BY year,
            month),2) AS percentage_change
FROM total_monthwise_flights; 