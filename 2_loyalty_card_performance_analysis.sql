/* QUERY 2
Loyalty Card Performance Analysis
Business question:
Which loyalty card type generates the highest flight activity, and how does its customer value compare with other card types?

Your query should extract:
- Loyalty Card type
- Number of distinct customers
- Total flights
- Total distance travelled
*/

SELECT clh.loyalty_card,
    COUNT(DISTINCT(clh.loyalty_number)) AS number_of_customers,
    SUM(cfa.total_flights) AS total_flights,
    SUM(cfa.distance) AS total_distance
FROM customer_loyalty_history AS clh
LEFT JOIN customer_flight_activity AS cfa
    ON clh.loyalty_number = cfa.loyalty_number
GROUP BY loyalty_card
ORDER BY total_flights DESC;