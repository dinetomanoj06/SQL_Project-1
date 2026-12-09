/*
QUERY 3
Geographic Flight Activity
Business question:
Which cities have the highest flight activity, and how does their activity compare across loyalty card types?

Your query should extract:
- City
- Province
- Loyalty Card type
- Total flights
- Total distance
- Rank of the city within each card type
*/

WITH total_number AS(
    SELECT DISTINCT loyalty_number,
        SUM(total_flights) AS total_calc_flights,
        SUM(distance) AS total_calc_distance
    FROM customer_flight_activity
    GROUP BY loyalty_number
)
SELECT *,
    RANK() OVER(PARTITION BY loyalty_card
                    ORDER BY total_flights DESC) AS rank
FROM(
    SELECT city,
        province,
        loyalty_card,
        ROUND(SUM(CASE WHEN clh.loyalty_card = 'Star' THEN tn.total_calc_flights
                    WHEN clh.loyalty_card = 'Aurora' THEN tn.total_calc_flights
                    WHEN clh.loyalty_card = 'Nova' THEN tn.total_calc_flights
                    ELSE 0 END),0) AS total_flights,
        ROUND(SUM(CASE WHEN clh.loyalty_card = 'Star' THEN tn.total_calc_distance
                    WHEN clh.loyalty_card = 'Aurora' THEN tn.total_calc_distance
                    WHEN clh.loyalty_card = 'Nova' THEN tn.total_calc_distance
                    ELSE 0 END),0) AS total_distance
    FROM customer_loyalty_history clh
    LEFT JOIN total_number tn ON clh.loyalty_number = tn.loyalty_number
    GROUP BY city,
        province,
        loyalty_card  
) AS main
ORDER BY total_flights DESC