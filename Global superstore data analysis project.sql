use indexing;
select * FROM SUPERSTORE;
describe SUPERSTORE;
ALTER TABLE SUPERSTORE RENAME COLUMN `Sub-Category` TO subcategory ;
 
-- 1 find total revenue  ,quantities and profit generated. 

SELECT  round(SUM(quantity * sales), 2) as Total_Revenue,
SUM(quantity) AS total_quantity,
round(SUM(profit),2 )AS total_profit 
from superstore;

-- 2 find the segmentwise distribution of the sales

select segment ,round(sum(sales),2)
from superstore
group by segment;

-- 3 find the top 3 most profitable products

select product_name, ROUND(sum(profit),2)as total_profit
from superstore
group by product_name
order by total_profit desc
limit 3 ;  

-- 4 find how many order are placed after january 2016
SELECT  count(order_id) as order_after_jan_1016
FROM SUPERSTORE
WHERE ORDER_DATE > '30/01/2016';


-- 5. How many states from Mexico are under the roof of business?

SELECT 
COUNT(DISTINCT State) AS Number_of_States
FROM SUPERSTORE
WHERE Country = 'Mexico';

-- 6. which products and subcategories are most and least profitable ?

-- Top 5 Most Profitable Products
-- MOST PROFITABLE PRODUCT
(SELECT 
Product_Name,
Subcategory,
sum(Profit) AS Total_Profit,
'Most Profitable' AS Profit_Category
 FROM Superstore
 GROUP BY Product_Name, Subcategory
 ORDER BY Total_Profit DESC
 LIMIT 1)

UNION ALL

(SELECT 
Product_Name,
subcategory,
SUM(Profit) AS Total_Profit,
'Least Profitable' AS Profit_Category
 FROM Superstore
 GROUP BY Product_Name, subcategory
 ORDER BY Total_Profit ASC
 LIMIT 1);



-- 7. Which customer segment contributes the most to the total revenue?
SELECT Segment, ROUND(SUM(Sales), 2) AS Total_Revenue
FROM SUPERSTORE
GROUP BY Segment
ORDER BY Total_Revenue DESC
LIMIT 1;

-- 8. What is the year-over-year growth in sales and Profit?
SELECT 
    YEAR(Order_Date) AS Order_Year,
    round(SUM(Sales),2) AS Total_Sales,
    round(SUM(Profit),2) AS Total_Profit
FROM SUPERSTORE
GROUP BY YEAR(Order_Date)
ORDER BY YEAR(Order_Date);

 -- 9. Which countries and cities are driving the highest sales?
 SELECT 
    Country,
    City,
    round(SUM(Sales),2) AS Total_Sales
FROM Superstore
GROUP BY Country, City
ORDER BY Total_Sales DESC;

 
-- 10. What is the average delivery time from order to ship date across regions?

SELECT 
    Region,
    AVG(DATEDIFF(Ship_Date, Order_Date)) AS Avg_Delivery_Days
FROM SUPERSTORE
GROUP BY Region
ORDER BY Avg_Delivery_Days;

-- 11. what is the profit distribution across order priority?


select order_priority,round(sum(profit),2) as profit_distribution_across_order_priority from superstore
group by order_priority 
 order by order_priority asc;

-- 12. Suggest data-driven recommendations for improving profit and reducing losses.

   SELECT
    Segment,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Superstore
GROUP BY Segment
ORDER BY Total_Profit DESC;


