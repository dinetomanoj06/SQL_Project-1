# SQL_Project#1 - Analysis of Airline Customers Loyalty History

## Project Overview
This project focuses on analysing an airline loyalty program using SQL to uncover insights into customer behaviour, flight activity, customer cancellation patterns, and loyalty point redemption.

The analysis explores customer demographics, loyalty card performance, geographic flight activity, monthly flight trends, and customer engagement through point accumulation and redemption.

The objective is to transform raw customer and flight activity data into meaningful business insights that can support data-driven decision-making.

[View Project](https://github.com/dinetomanoj06/SQL_Project-1)

## Business Objectives
- Analyse customer cancellation patterns across different loyalty card types.

- Evaluate loyalty card performance based on customer count, flight activity, and travel distance.

- Identify cities with the highest flight activity across loyalty card types.

- Examine monthly flight activity trends and month-over-month changes.

- Investigate customer flight activity and loyalty point redemption behaviour.

## Dataset Description

The project uses two datasets:
### 1. Customer Loyalty History
Contains customer-level information related to demographics, loyalty membership, and customer value.

**Key attributes:**

- loyalty_number(primary key)

- country

- city

- province

- loyalty_card

- clv

- enrollment_year

- cancellation_year

- cancellation_month

### 2. Customer Flight Activity

Contains monthly flight activity and loyalty point transaction information for customers.

**Key attributes:**

- loyalty_number(foreign key)

- year

- month

- total_flights

- distance

- points_accumulated

- points_redeemed

### Dataset relationship
The datasets are connected using loyalty_number.

- customer_loyalty_history contains customer-level records.

- customer_flight_activity contains monthly activity records.

- The relationship between the datasets is one-to-many.

## Tools & Technologies
- **PostgreSQL** – Data querying and analysis

- **SQL** – Data aggregation, filtering, and analytical calculations

- **Visual Studio Code** – SQL development environment

- **DBeaver** – Database exploration and query execution

- **Git & GitHub** – Version control and project documentation

## SQL Concepts Used

- **SELECT, WHERE, ORDER BY**

- **GROUP BY** and **aggregate functions**

- **JOINs (LEFT JOIN)**

- Conditional aggregation using **CASE WHEN** and **FILTER**

- **Common Table Expressions (CTEs)**

- **Subqueries**

- **Window Functions (ROW_NUMBER, LAG)**

- **COUNT DISTINCT**

- **Data aggregation** and **calculated metrics**

## Business Questions & Analysis
### Query 1: Customer Cancellation Analysis

**Business Question:**

How does customer cancellation differ across loyalty card types, and what is the average Customer Lifetime Value (CLV) associated with each group?

**Analysis:**

- Calculate cancelled and non-cancelled customer counts.

- Determine cancellation percentage by loyalty card type.

- Compare average CLV across loyalty card types.

[View Query 1](/SQL_Scripts/1_customer_cancellation_analysis.sql)

### Query 2: Loyalty Card Performance Analysis

**Business Question:**

Which loyalty card type generates the highest flight activity, and how does its customer value compare with other card types?

**Analysis:**

- Calculate the number of distinct customers by loyalty card type.

- Aggregate total flights.

- Calculate total distance travelled.

-  Compare overall flight activity across loyalty card types.

[View Query 2](/SQL_Scripts/2_loyalty_card_performance_analysis.sql)

### Query 3: Geographic Flight Activity

**Business Question:**

Which cities have the highest flight activity, and how does their activity compare across loyalty card types?

**Analysis:**

- Aggregate customer flight activity by city and loyalty card type.

- Calculate total flights and total distance.

- Rank cities within each loyalty card type based on flight activity.

[View Query 3](/SQL_Scripts/3_geographic_flight_activity.sql)

### Query 4: Monthly Flight Activity Trend

**Business Question:**

How did the airline's monthly flight activity change during 2017 and 2018? Which months experienced the largest increases or decreases?

**Analysis:**

- Calculate monthly total flights.

- Retrieve previous month's flight total using LAG.

- Calculate month-over-month change.

- Determine percentage change in monthly flight activity.

[View Query 4](/SQL_Scripts/4_monthly_flight_activity_trend.sql)

### Query 5: Customer Loyalty Value Segmentation

**Business Question:**

Identify customers with significant flight activity and examine their loyalty point redemption behaviour.

**Analysis:**

- Calculate total flights per customer.

- Aggregate total points accumulated and redeemed.

- Calculate redemption-to-accumulation percentage.

- Examine customers with high redemption percentages

**Note:** The redemption-to-accumulation ratio is calculated using the points accumulated and redeemed within the available dataset period (2017–2018). Since customers may have carried forward points from previous periods, the ratio may exceed 100% for certain customers. Therefore, this metric does not necessarily represent their lifetime point redemption behaviour.

[View Query 5](/SQL_Scripts/5_customer_loyalty_value_segmentation.sql)

## Project Structure

```
Airline-Loyalty-Program-Analysis/
│
├── SQL_Queries/
│   ├── Query_1_Cancellation_Analysis.sql
│   ├── Query_2_Loyalty_Card_Performance.sql
│   ├── Query_3_Geographic_Flight_Activity.sql
│   ├── Query_4_Monthly_Flight_Trend.sql
│   └── Query_5_Loyalty_Value_Segmentation.sql
│
├── Project_Datasets/
│   ├── Customer_Loyalty_History.csv
│   └── Customer_Flight_Activity.csv
│
├── README.md
└── .gitignore
```
## Conclusion
This project demonstrates the use of SQL for customer analytics, flight activity analysis, trend identification, and loyalty program evaluation.

Through the application of aggregations, JOINs, CTEs, subqueries, and window functions, the project transforms raw relational data into structured analytical results that can help understand customer engagement and loyalty program performance.

## Author:
**Dineto Manoj**

B.Tech – Computer Science and Engineering (Data Science)

[GitHub Profile](https://github.com/dinetomanoj06)