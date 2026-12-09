/*
QUERY 1
Customer Cancellation Analysis
Business question:
How does customer cancellation differ across loyalty card types, and what is the average CLV of cancelled versus non-cancelled customers?

Your query should extract:
- Loyalty Card type
- Cancelled customer count
- Non-cancelled customer count
- Cancellation percentage
- Average CLV for each group
*/

SELECT loyalty_card,
    COUNT(*) FILTER(WHERE Cancellation_Month IS NOT NULL) AS cancelled,
    COUNT(*) FILTER(WHERE Cancellation_Month IS NULL) AS Active,
    ROUND((COUNT(*) FILTER(WHERE Cancellation_Month IS NOT NULL)* 100.0) / COUNT(*), 2) AS Cancellation_percentage,
    ROUND(AVG(clv) ,0) AS avg_clv
FROM customer_loyalty_history
GROUP BY loyalty_card
ORDER BY Cancellation_percentage;