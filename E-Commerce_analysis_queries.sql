/* =====================================================
   E-COMMERCE BUSINESS PERFORMANCE ANALYSIS
   Author: Zayed Khan
   Description: SQL queries used for revenue, product,
   customer and retention analysis.
   ===================================================== */
 --Tested on SQLite
-- Tables: Orders, Customers, Products, Categories

/* =====================================================
   1. REVENUE & GROWTH ANALYSIS
   ===================================================== */

-- 1.1 Total Sales & Profit by Category

Select
    product_category, 
    sum(Sales) as Total_Sales, 
    sum(Profit) as Total_Profit
from orders 
group by product_category
order by Total_Sales desc;

-- 1.2 Monthly Sales & Profit Trend

Select 
                sum(Sales) as Total_Sales, 
                sum(Profit) as Total_Profit, 
                Product
            from orders
            group by Product
            order by Total_Sales desc, 
            Total_Profit desc;

-- 1.3 Monthly sales
SELECT strftime('%m', order_date) AS order_month,
          SUM(Sales) AS total_sales,
          SUM(Profit) AS total_profit
          FROM Orders
          GROUP BY order_month
          ORDER BY order_month;

-- 1.4 Month over month sales growth

with monthly_sales as
            (
            Select strftime('%m',Order_date) as Order_Month,
            sum(Sales) 
            as Total_Sales
            from Orders
            group by Order_Month
            ),
            Orders_with_previous_month_sales as
            (
            select *,
            lag(Total_Sales) over (order by Order_Month) as Previous_Month_Sales
            from monthly_sales
            )
            select Order_Month,Total_Sales-Previous_Month_Sales as Sales_Growth
            from Orders_with_previous_month_sales
            where Previous_Month_Sales is not null

-- 1.5 Monthly sales, profit and average order value

Select strftime('%Y-%m', order_date) as Order_Month,
            count(Distinct order_id) as Num_Orders,
            round(sum(Sales)*1.0/nullif(count(Distinct order_id),0),2) 
            as Avg_order_value, 
            sum(Sales) as Total_Sales,

            sum(Profit) as Total_Profit
            from Orders
            group by Order_Month


-- 2.1  Top 3 products by sales in each category

    with order_details as 
          (
          select Product, 
          Product_Category, 
          sum(Sales) as total_sales from orders 
          group by Product_category,
          Product
          )

          Select Product, 
          Product_Category, 
          total_sales from (
          select o.*,
          rank() over (partition by 
                       Product_Category 
                       order by total_sales desc) 
                       as sales_rank
          from order_details o)
          where sales_rank <= 3
          order by Product_Category, 
                   sales_rank;

-- 2.2 Product contribution to total sales and orders

SELECT p.Product,
       p.No_of_Orders,
       ROUND(p.No_of_Orders*100.0/t.Total_Orders,2) AS Pct_Orders,
       p.Total_Sales,
       ROUND(p.Total_Sales*100.0/t.Total_Sales,2) AS Pct_Revenue
FROM (
  SELECT Product, 
  COUNT(*) AS No_of_Orders, 
  SUM(Sales) AS Total_Sales
  FROM Orders 
  GROUP BY Product
) p
CROSS JOIN (
  SELECT COUNT(*) AS Total_Orders, SUM(Sales) AS Total_Sales FROM Orders
) t
ORDER BY Pct_Orders DESC;

--3.1 Top 20 customers by sales, profit, number of orders and average order value

Select customer_id,
           sum(o.Sales) as Total_Sales, 
           sum(o.Profit) as Total_Profit,
           COUNT(DISTINCT o.order_id) AS Num_Orders,
           ROUND(SUM(o.Sales)*1.0/NULLIF(COUNT(DISTINCT o.order_id),0),2) 
           AS Avg_Order_Value
            from Orders o
            
            group by customer_id
            order by Total_Sales desc, 
            Total_Profit desc 
            Limit 20

--3.2 Customer login type analysis - average order value, number of customers, orders, sales and profit by login type

Select 
    Customer_Login_type,
    round(sum(Sales)*1.0/nullif(count(distinct order_id),0),2) as Avg_order_value, 
    count(DISTINCT customer_id) AS Num_Customers,
    COUNT(DISTINCT order_id) AS Num_Orders,
    sum(Sales) as Total_Sales, 
    sum(Profit) as Total_Profit
    from Orders o
    group by Customer_Login_type
    order by Avg_order_value desc


--3.3 Customer segmentation based on frequency and value - average sales, profit and number of customers in each segment

with customer_orders as (
            Select sum(Sales) as Total_Sales, 
            sum(Profit) as Total_Profit,
            round(julianday('now') - julianday(max(order_date)),0) as most_recent_order_date,
            count(distinct order_id) as No_of_Orders,
            Customer_id
            from Orders o
            group by Customer_id),

            customer_segments as (
            Select *,
            case when No_of_Orders >= 5 then 'Frequent'
                 when No_of_Orders >= 2 then 'Occasional'
                 else 'Rare' end as Frequency_Segment,
            case when Total_Sales >= 644 then 'High Value'
                 when Total_Sales >= 316 then 'Medium Value'
                 else 'Low Value' end as Value_Segment
             from customer_orders),

            customer_segmentation as (
            select *,
            Frequency_Segment || ' - ' || Value_Segment AS Customer_Segment
            from customer_segments)

            select AVG(Total_Sales) as Avg_Sales,
                   sum(Total_Sales) as Total_Sales, 
                   sum(Total_Profit) as Total_Profit, 
                   Customer_Segment
            from customer_segmentation 
            group by Customer_Segment
            order by Total_Sales desc, 
            Total_Profit desc


--4.1 Customer retention analysis - average time between repeat orders for customers with multiple orders


 WITH customer_orders AS (
         SELECT Customer_id, 
                Order_date,
                LAG(Order_date) OVER (PARTITION BY 
                                      Customer_id 
                                      ORDER BY Order_date) 
                AS Previous_Order_Date
        FROM Orders
),
gaps AS (
  SELECT Customer_id,
         ROUND(AVG(julianday(Order_date) - julianday(Previous_Order_Date)), 1) 
         AS Avg_Days_Between_Orders,
         COUNT(*) AS Num_Repeat_Orders
  FROM customer_orders
  WHERE Previous_Order_Date IS NOT NULL
  GROUP BY Customer_id
)
SELECT * FROM gaps
ORDER BY Avg_Days_Between_Orders ASC;




