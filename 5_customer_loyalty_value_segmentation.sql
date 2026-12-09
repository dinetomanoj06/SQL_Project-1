/*
QUERY 5
Customer Loyalty Value Segmentation
Business question:
Identify highly valuable customers who have accumulated significant flight activity and examine their point redemption behaviour.

Your query should extract:
- Loyalty Number
- Loyalty Card type
- CLV
- Total flights
- Total points accumulated
- Total points redeemed
- Redemption-to-accumulation ratio
*/

SELECT *
FROM customer_flight_activity
LIMIT 10;