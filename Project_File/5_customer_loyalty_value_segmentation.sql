/*
QUERY 5
Customer Loyalty Value Segmentation
Business question:
Identify highly valuable customers who have accumulated significant flight activity and examine their point redemption behaviour.

Your query should extract:
- Loyalty Number
- Loyalty Card type
- Total flights
- Total points accumulated
- Total points redeemed
- Redemption-to-accumulation ratio
*/

WITH points_table AS(
    SELECT loyalty_number,
        SUM(total_flights) AS total_flights_taken,
        SUM(points_accumulated) AS total_points_accumulated,
        SUM(points_redeemed) AS total_points_redeemed
    FROM customer_flight_activity
    GROUP BY loyalty_number
)
SELECT clh.loyalty_number,
    clh.loyalty_card,
    pt.total_flights_taken,
    pt.total_points_accumulated,
    pt.total_points_redeemed,
    ROUND((pt.total_points_redeemed * 100 / pt.total_points_accumulated), 2) AS redemption_percentage
FROM customer_loyalty_history clh
LEFT JOIN points_table pt ON clh.loyalty_number = pt.loyalty_number
WHERE pt.total_points_accumulated > 0
ORDER BY redemption_percentage DESC;