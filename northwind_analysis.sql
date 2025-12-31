-- Northwind SQL Analysis Project
-- Description: This project contains 7 queries analyzing sales, customers, products, shippers, and revenue.


-- Query 1: Top 5 selling products
-- Shows the 5 products with the highest number of units sold, including category info
select p.ProductID,p.ProductName,c.CategoryName, sum(od.Quantity) as total_units_sold from products p
join orderdetails od 
on p.ProductID=od.ProductID
join categories c
on c.CategoryID=p.CategoryID
group by p.ProductID,p.ProductName, c.CategoryName
order by total_units_sold desc
limit 5;

----------------------------------------------------------

-- Query 2:Products above average price
-- List of products with price higher than the average unit price
select ProductID,ProductName,round(UnitPrice,2) from products
where UnitPrice> (select avg(UnitPrice) from products);

----------------------------------------------------------

-- Query 3: Top customers with most orders
-- Shows the top 5 customers by number of orders including their country
select c.CompanyName,c.Country, count(o.OrderID) as total_orders from customers c 
join orders o 
on c.customerID=o.customerID
group by c.CustomerID,c.CompanyName,c.Country
order by total_orders desc
limit 5;

----------------------------------------------------------

--  Query 4: Total 3 Companies by total revenue
-- Calculates total revenue per customer and shows the top 3
with CTE_order_amount AS
(SELECT 
  OrderID,
  Quantity,
  UnitPrice,
  round(Quantity * UnitPrice,2) AS total_amount
FROM orderdetails)

select c.CustomerID,c.CompanyName,sum(CTE_order_amount.total_amount) as total_revenue from
CTE_order_amount 
join orders o
on o.OrderID=CTE_order_amount.orderID
join customers c
on c.CustomerID=o.CustomerID
group by c.CustomerID,c.CompanyName
ORDER BY total_revenue desc
limit 3;

----------------------------------------------------------

-- Query 5: Delayed orders per shipping company 
-- Shows which shippers have most delays
select sh.ShipperID,sh.CompanyName,count(o.OrderID) as total_orders,
sum(case when o.ShippedDate>o.RequiredDate then 1 else 0 end) as delayed_orders
from shippers sh
join orders o 
on sh.ShipperID=o.ShipVia
group by sh.ShipperID,sh.CompanyName
order by delayed_orders desc;

----------------------------------------------------------

-- Query 6: Top selling categories by total revenue
-- Calculates total revenue per category to identify the most profitable product categories
select cat.CategoryID,cat.CategoryName, round(sum(od.UnitPrice * od.Quantity),2) as total_sales
from orderdetails od
join products p
on od.ProductID=p.ProductID
join categories cat
on cat.CategoryID=p.CategoryID
group by cat.CategoryID,cat.CategoryName
order by total_sales desc;

----------------------------------------------------------

-- Query 7: Revenue per Year
-- Shows total number of orders and revenue per year to track company performance over time
select count(o.OrderID) as total_orders,year(o.OrderDate) as year, round(sum(od.Quantity*od.UnitPrice),2) as yearly_revenue from orders o
join orderdetails od
on o.OrderID=od.OrderID
group by year(o.OrderDate)
order by yearly_revenue desc;





