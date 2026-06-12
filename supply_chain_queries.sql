create database Supply_Chain;
use Supply_Chain;
select * from clean_supply_chain
limit 5;

#TOTAL SALES
select sum(Sales) as Total_Sales
from clean_supply_chain;

#TOTAL PROFIT
select sum(Benefit_per_order) as Total_Profit
from clean_supply_chain;

#Top Products
select Product_Name,
            sum(Sales) as Revenue
from clean_supply_chain
group by Product_Name
order by Revenue desc
limit 10;

#Category Analysis
select Category_Name,
sum(Sales) as Total_Sales
from clean_supply_chain
group by Category_Name
order by Total_Sales desc
limit 10;

#Shipping Delay Analysis
select Shipping_Mode,
avg(Delivery_Delay) as Avg_Del
from clean_supply_chain
group by Shipping_Mode;

#Country Revenue
select Order_Country,
sum(Sales) as Revenue
from clean_supply_chain
group by Order_Country
order by Revenue DESC
limit 10;

#Customer Segment Analysis
select Customer_Segment,
sum(Sales) as Revenue
from clean_supply_chain
group by Customer_Segment
order by Revenue desc;

#Late Delivery Percentage
SELECT (sum(Late_delivery_risk) / count(*)) * 100 as Late_Delivery_Percentage
from clean_supply_chain;