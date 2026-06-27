create database Grocery_analysis;

use Grocery_analysis;

create table grocery_data(
	Product_ID varchar(50) Primary Key,
	Product_Name Varchar(100),
    Category varchar(50),
    Supplier_ID varchar(50),
    Supplier_Name varchar(100),
    Stock_Quantity int,
    Reorder_Level int,
    Reorder_Quantity int,
    Unit_Price Decimal(10,2),
    Date_Received date,
    Last_Order_Date date,
    Expiration_Date date,
    Warehouse_Location varchar(100),
    Sales_Volume int,
    Inventory_Turnover_Rate decimal(10,2),
    Status varchar(50),
    Inventory_Value decimal(12,2),
    Estimated_Revenue decimal(12,2),
    Needs_Reorder varchar(10)
);

select * from grocery_data limit 5;

select count(*) from grocery_data where Product_ID is null;

select count(*) from grocery_data;

describe grocery_data;

select count(distinct Product_ID) from grocery_data; # 990 product_ids are distinct.

select count(distinct Supplier_Name)from grocery_data; # 350 distinct suppliers

select Min(Unit_Price),Max(Unit_Price) from grocery_data; #min price:0.2, max unit price: 98.43

select Min(Sales_Volume), Max(Sales_Volume) from grocery_data; #min sales:20, max sales:100

#1. Top Selling Products(Which Products are customers buying the most?)
select Product_Name, sum(Sales_Volume) as Total_Sales from grocery_data
group by Product_Name
order by Total_Sales desc limit 10;

#2. Revenue by Category(which category generates the most revenue?)
select Category, sum(Estimated_Revenue) as Revenue from grocery_data
group by Category
order by Revenue desc;

#3. Low Stock Products(which products are at risk of running out?)
select Product_Name, Stock_Quantity, Reorder_Level from grocery_data
where Stock_Quantity < Reorder_Level;

#4 Supplier Performance(which suppliers contribute the most sales?)
select Supplier_Name, sum(Sales_Volume) as Total_sales from grocery_data
group by Supplier_Name
order by Total_sales desc;

#5 Slow moving Products(which products are selling slowly?)
select Product_Name, Inventory_Turnover_Rate from grocery_data
order by Inventory_Turnover_Rate asc limit 10;


