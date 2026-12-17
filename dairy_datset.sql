
CREATE TABLE `dairy_dataset` (
  `Location` text,
  `Total Land Area (acres)` double DEFAULT NULL,
  `Number of Cows` int DEFAULT NULL,
  `Farm Size` text,
  `Date` text,
  `Product ID` int DEFAULT NULL,
  `Product Name` text,
  `Brand` text,
  `Quantity (liters/kg)` double DEFAULT NULL,
  `Price per Unit` double DEFAULT NULL,
  `Total Value` double DEFAULT NULL,
  `Shelf Life (days)` int DEFAULT NULL,
  `Storage Condition` text,
  `Production Date` text,
  `Expiration Date` text,
  `Quantity Sold (liters/kg)` int DEFAULT NULL,
  `Price per Unit (sold)` double DEFAULT NULL,
  `Approx. Total Revenue(INR)` double DEFAULT NULL,
  `Customer Location` text,
  `Sales Channel` text,
  `Quantity in Stock (liters/kg)` int DEFAULT NULL,
  `Minimum Stock Threshold (liters/kg)` double DEFAULT NULL,
  `Reorder Quantity (liters/kg)` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


select*
from dairy_dataset
limit 10;

-- Creating staging table
create table staging_table like dairy_dataset;
insert into staging_table 
select *
from dairy_dataset;
select*
from staging_table
limit 10;
 
 -- Data cleaning
 
 -- checking duplicate
 select *, row_number() over(partition by  `Location`,`Total Land Area (acres)`,`Farm Size`,
 `Date`, `Product ID`,`Product Name`,`Brand`,  `Production Date`, `Expiration Date`,`Customer Location`)
 as row_num
 from staging_table;
 
 with staging_cts as (
  select *, row_number() over(partition by  `Location`,`Total Land Area (acres)`,`Farm Size`,
 `Date`, `Product ID`,`Product Name`,`Brand`,  `Production Date`, `Expiration Date`,`Customer Location`)
 as row_num
 from staging_table)
 select*
 from staging_cts
 where row_num>1;
 
 -- after checking duplicate with row_number and cts we notice that there is no duplicates in the the dataset
 
 -- coulmns standardization
 
select*
from staging_table
limit 10;

-- location standardization

select distinct Location
from staging_table
order by Location asc;

update staging_table set Location=TRIM(Location);

-- far size  standardization

select distinct `Farm Size`
from staging_table
order by `Farm Size` asc;

update staging_table set `Farm Size`=TRIM(`Farm Size`);

--  Product name standardization 

select distinct `Product Name`
from staging_table
order by `Product Name` asc;

update staging_table set  `Product Name`=TRIM(`Product Name`);

-- brand standardization

select distinct `Brand`
from staging_table
order by `Brand` asc;

update staging_table set `Brand`=TRIM(`Brand`);

-- storage condition standardization
 select distinct `Storage Condition`
 from staging_table
 order by `Storage Condition` asc;

update staging_table set `Storage Condition`=TRIM(`Storage Condition`);

-- customer channel standardization
 select distinct `Customer Location`
 from staging_table
 order by `Customer Location` asc;
 
 update staging_table set `Customer Location`=TRIM(`Customer Location`);
 
 -- sale channel standardization
 
 select distinct `Sales Channel`
 from staging_table
 order by `Sales Channel` asc;
 
 update staging_table set `Sales Channel`=TRIM(`Sales Channel`);
 
 -- date standardization
 
 update staging_table set `Date`=str_to_date(`Date`,'%Y-%m-%d');
 
 update staging_table set  `Production Date`=str_to_date( `Production Date`,'%Y-%m-%d');
 
 update staging_table set `Expiration Date`=str_to_date(`Expiration Date`,'%Y-%m-%d');
 

 
 -- renaming columns
 
 alter table staging_table  rename column `Total Land Area (acres)` to `Total_Land_Area(acres)`;
 alter table staging_table rename column `Number of Cows` to Number_of_Cows;
 alter table staging_table rename column `Farm Size` to Farm_Size;
 alter table staging_table rename column `Product ID` to Product_ID;
 alter table staging_table rename column `Product Name` to Product_Name;
 alter table staging_table rename column `Quantity (liters/kg)` to `Quantity(liters/kg)`;
 alter table staging_table rename column  `Price per Unit` to  Price_per_Unit;
 alter table staging_table rename column `Total Value` to `Total_Value`;
alter table staging_table rename column `Shelf Life (days)` to `Shelf_Life(days)`;
alter table staging_table rename column `Storage Condition` to `Storage_Condition`;
alter table staging_table rename column `Production Date` to `Production_Date`;
alter table staging_table rename column  `Expiration Date` to `Expiration_Date`;
alter table staging_table rename column `Quantity Sold (liters/kg)` to `Quantity_Sold(liters/kg)`;
alter table staging_table rename column `Price per Unit (sold)` to `Price_per_Unit(sold)`;
alter table staging_table rename column `Approx. Total Revenue(INR)` to `Approx_Total_Revenue(INR)`;
alter table staging_table rename column `Customer Location` to `Customer_Location`;
alter table staging_table rename column `Sales Channel` to `Sales_Channel`;
alter table staging_table rename column `Quantity in Stock (liters/kg)` to `Quantity_in_tock(liters/kg)`;
alter table staging_table rename column `Minimum Stock Threshold (liters/kg)` to `Minimum_Stock_Threshold(liters/kg)`;
alter table staging_table rename column `Reorder Quantity (liters/kg)` to `Reorder_Quantity(liters/kg)`;

select*
from staging_table 
limit 10;


 -- numeric value standardization
 update staging_table set Total_Value=round(`Quantity(liters/kg)`*Price_per_Unit,2);
 update staging_table set `Approx_Total_Revenue(INR)`=round(`Quantity_Sold(liters/kg)`*`Price_per_Unit(sold)`,2);
 
 select *
from staging_table
limit 10;

select `Shelf_Life(days)`,datediff(Expiration_Date,Production_Date)
from staging_table;

update staging_table set `Shelf_Life(days)`=datediff(Expiration_Date,Production_Date);
 
 -- checking null values
 
 select Location
 from staging_table
 where Location is NULL or Location="";
 


 select Number_of_Cows
 from staging_table
 where Number_of_Cows is NULL or Number_of_Cows="";
 
 
  select Farm_Size
 from staging_table
 where Farm_Size is NULL or Farm_Size="";
 
  select Date
 from staging_table
 where Date is NULL or Date="";
 
  select Product_Name
 from staging_table
 where Product_Name is NULL or Product_Name="";
 
  select Brand
 from staging_table
 where Brand is NULL or Brand="";
 
  select `Quantity(liters/kg)`
 from staging_table
 where `Quantity(liters/kg)` is NULL or `Quantity(liters/kg)`="";
 
  select Price_per_Unit
 from staging_table
 where Price_per_Unit is NULL or Price_per_Unit="";
 
  select Total_Value
 from staging_table
 where Total_Value is NULL or Total_Value="";
 
  select `Shelf_Life(days)`
 from staging_table
 where `Shelf_Life(days)` is NULL or `Shelf_Life(days)`="";
 
  select Storage_Condition
 from staging_table
 where Storage_Condition is NULL or Storage_Condition="";
 
  select Production_Date
 from staging_table
 where Production_Date is NULL or Production_Date="";
 
  select Expiration_Date
 from staging_table
 where Expiration_Date is NULL or Expiration_Date="";
 
  select `Quantity_Sold(liters/kg)`
 from staging_table
 where `Quantity_Sold(liters/kg)` is NULL or `Quantity_Sold(liters/kg)`="";
 
  select `Price_per_Unit(sold)`
 from staging_table
 where `Price_per_Unit(sold)` is NULL or `Price_per_Unit(sold)`="";
 
  select `Approx_Total_Revenue(INR)`
 from staging_table
 where `Approx_Total_Revenue(INR)` is NULL or `Approx_Total_Revenue(INR)`="";
 
  select Customer_Location
 from staging_table
 where Customer_Location is NULL or Customer_Location="";
 
  select Sales_Channel
 from staging_table
 where Sales_Channel is NULL or Sales_Channel="";
 
  select `Quantity_in_tock(liters/kg)`
 from staging_table
 where `Quantity_in_tock(liters/kg)` is NULL or `Quantity_in_tock(liters/kg)`="";
 
  select `Minimum_Stock_Threshold(liters/kg)`
 from staging_table
 where `Minimum_Stock_Threshold(liters/kg)` is NULL or `Minimum_Stock_Threshold(liters/kg)`="";
 
  select `Reorder_Quantity(liters/kg)`
 from staging_table
 where `Reorder_Quantity(liters/kg)` is NULL or `Reorder_Quantity(liters/kg)`="";

-- there is no null value in each column

-- data analysis
select *
from staging_table 
limit 10;

-- stats description

-- number of cows
select min(Number_of_Cows) as min_cows, max(Number_of_Cows) as max_cows,
avG(Number_of_Cows) as avg_cows,sum(Number_of_Cows) as Total_cows
from staging_table;

-- total cows is 237718
-- min cows is 10
-- max cows is 100
-- average number of cows is 54.96 around 55

-- Quantity
select min(`Quantity(liters/kg)`) as min_quantity, max(`Quantity(liters/kg)`) as max_quantity,
round(avG(`Quantity(liters/kg)`),2) as avg_quantity,round(sum(`Quantity(liters/kg)`),2) as Total_quantity
from staging_table;

-- total Quantity is '2165322.74'
-- min Quantity is 1.17
-- max Quantity is 999.93
-- average Quantity is 500.65

-- Price_per_Unit
select min(`Price_per_Unit`) as min_unit_price, max(`Price_per_Unit`) as max_unit_price,
round(avG(`Price_per_Unit`),2) as avg_unit_price,round(sum(`Price_per_Unit`),2) as Total_unit_price
from staging_table;

-- total  Price_per_Unit is 236949.18
-- min Price_per_Unit is 10.03
-- max Price_per_Unit is 99.99
-- average Price_per_Unit is 54.79

-- Total_Value
select min(Total_Value) as min_value, max(Total_Value) as max_value,
round(avG(Total_Value),2) as avg_value,round(sum(Total_Value),2) as Total_value
from staging_table;

-- total value is 118322681.32
-- min Value is 42.52
-- max value is 99036.37
-- average value is 27357.85

-- Shelf_Life(days)
select min(`Shelf_Life(days)`) as min_shelf_life, max(`Shelf_Life(days)`) as max_shelf_life,
round(avG(`Shelf_Life(days)`),2) as avg_shelf_life,round(sum(`Shelf_Life(days)`),2) as Total_shelf_life
from staging_table;

-- total shelf_life is 125977
-- min shelf_life is 1
-- max shelf_life is 150
-- average shelf life is 29.13

-- Quantity_Sold(liters/kg)
select min(`Quantity_Sold(liters/kg)`) as min_quantity_sold, max(`Quantity_Sold(liters/kg)`) as max_quantity_sold,
round(avG(`Quantity_Sold(liters/kg)`),2) as avg_quantity_sold,round(sum(`Quantity_Sold(liters/kg)`),2) as Total_quantity_sold
from staging_table;

-- total quantity sold is 1073011
-- min quantity sold is 1
-- max quantity sold is 960
-- average quantity sold is 248.10

-- Price_per_Unit(sold)
select min(`Price_per_Unit(sold)`) as min_sold_unit_price, max(`Price_per_Unit(sold)`) as max_sold_unit_price,
round(avG(`Price_per_Unit(sold)`),2) as avg_sold_unit_price,round(sum(`Price_per_Unit(sold)`),2) as Total_sold_unit_price
from staging_table;

-- total price_per_unit_sold is 236919.78
-- min price_per_unit_sold is 5.21
-- max price_per_unit_sold is 104.51
-- average price_per_unit_sold is 54.78

-- Approx_Total_Revenue(INR)
select min(`Approx_Total_Revenue(INR)`) as min_revenue, max(`Approx_Total_Revenue(INR)`) as max_revenue,
round(avG(`Approx_Total_Revenue(INR)`),2) as avg_revenue,round(sum(`Approx_Total_Revenue(INR)`),2) as Total_revenue
from staging_table;

-- total revenue is 58734647.86
-- min revenue is 12.52
-- max revenue is 89108.9
-- average revenue is 13580.27


-- Quantity_in_tock(liters/kg)
select min(`Quantity_in_tock(liters/kg)`) as min_quantity_in_stock, max(`Quantity_in_tock(liters/kg)`) as max_quantity_in_stock,
round(avG(`Quantity_in_tock(liters/kg)`),2) as avg_quantity_in_stock,round(sum(`Quantity_in_tock(liters/kg)`),2) as Total_quantity_in_stock
from staging_table;

-- total quantity in stock is 1090197
-- min quantity in stock is 0
-- max quantity in stock is 976
-- average quantity in stock is 252.07

-- Minimum_Stock_Threshold(liters/kg)
select min(`Minimum_Stock_Threshold(liters/kg)`) as min_stock_thresh, max(`Minimum_Stock_Threshold(liters/kg)`) as max_stock_thresh,
round(avG(`Minimum_Stock_Threshold(liters/kg)`),2) as avg_stock_thresh,round(sum(`Minimum_Stock_Threshold(liters/kg)`),2) as Total_stock_thresh
from staging_table;

-- total Minimum_Stock_Threshold is 241448.07
-- min Minimum_Stock_Threshold is 10.02
-- max Minimum_Stock_Threshold is 99.99
-- average Minimum_Stock_Threshold 55.83

-- Reorder_Quantity(liters/kg)
select min(`Reorder_Quantity(liters/kg)`) as min_reorder_quantity, max(`Reorder_Quantity(liters/kg)`) as max_reorder_quantity,
round(avG(`Reorder_Quantity(liters/kg)`),2) as avg_reorder_quantity,round(sum(`Reorder_Quantity(liters/kg)`),2) as Total_reorder_quantity
from staging_table;

-- total reorder quantity is 471891.32
-- min reorder quantity is 20.02
-- max reorder quantity is 199.95
-- average reorder quantity 109.11



select *
from staging_table 
limit 10;

select distinct Product_Name
from staging_table ;

-- 

select sum(`Price_per_Unit(sold)`)-sum(Price_per_Unit)
from staging_table;

-- the company will hardly make profit because the sold price is less than the original price


 

 select `Quantity_in_tock(liters/kg)`,`Minimum_Stock_Threshold(liters/kg)`,
 CASE
 when `Quantity_in_tock(liters/kg)`>`Minimum_Stock_Threshold(liters/kg)` then "Suffisant Stock"
 when `Quantity_in_tock(liters/kg)`<`Minimum_Stock_Threshold(liters/kg)` then "Stock below minimum stock"
 when `Quantity_in_tock(liters/kg)`=0 then "out of stock"
 end as stock_status
from staging_table 
;



select count(*)
from( select `Quantity_in_tock(liters/kg)`,`Minimum_Stock_Threshold(liters/kg)`,
 CASE
 when `Quantity_in_tock(liters/kg)`>`Minimum_Stock_Threshold(liters/kg)` then "Suffisant Stock"
 when `Quantity_in_tock(liters/kg)`<`Minimum_Stock_Threshold(liters/kg)` then "Stock below minimum stock"
 when `Quantity_in_tock(liters/kg)`=0 then "out of stock"
 end as stock_status
from staging_table ) as th
where stock_status="Suffisant Stock";
-- 6812 product are in suffisent stock

select count(*) 
from( select `Quantity_in_tock(liters/kg)`,`Minimum_Stock_Threshold(liters/kg)`,
 CASE
 when `Quantity_in_tock(liters/kg)`>`Minimum_Stock_Threshold(liters/kg)` then "Suffisant Stock"
 when `Quantity_in_tock(liters/kg)`<`Minimum_Stock_Threshold(liters/kg)` then "Stock below minimum stock"
 when `Quantity_in_tock(liters/kg)`=0 then "out of stock"
 end as stock_status
from staging_table ) as th
where stock_status="Stock below minimum stock";

-- 1836 product are below the minimum stock



select count(*)
from( select `Quantity_in_tock(liters/kg)`,`Minimum_Stock_Threshold(liters/kg)`,
 CASE
 when `Quantity_in_tock(liters/kg)`>`Minimum_Stock_Threshold(liters/kg)` then "Suffisant Stock"
 when `Quantity_in_tock(liters/kg)`<`Minimum_Stock_Threshold(liters/kg)` then "Stock below minimum stock"
 when `Quantity_in_tock(liters/kg)`=0 then "out of stock"
 end as stock_status
from staging_table ) as th
where stock_status="out of stock";

-- there is no product out of stock


select Sales_Channel,round(sum(`Approx_Total_Revenue(INR)`),2) as total_revenue,
round(sum(`Approx_Total_Revenue(INR)`)*100/sum(sum(`Approx_Total_Revenue(INR)`)) over(),2) as percentage
from staging_table
group by Sales_Channel
order by total_revenue desc;

-- the retail produce 35.52% of the revenue
-- the wholesale produce 34.42% of the revenue
-- the online sale produce 30.06% of the revenue

select*
from staging_table
limit 10;

select `Shelf_Life(days)`,
case
when `Shelf_Life(days)` between 0 and 7 then 'very short life'
when `Shelf_Life(days)` between 8 and 30 then 'short life'
when `Shelf_Life(days)` between 31 and 90 then 'medium life'
when `Shelf_Life(days)`>90 then 'long life'
end as product_life_status

from staging_table;


select *,
case
when `Shelf_Life(days)` between 0 and 7 then 'very short life'
when `Shelf_Life(days)` between 8 and 30 then 'short life'
when `Shelf_Life(days)` between 31 and 90 then 'medium life'
when `Shelf_Life(days)`>90 then 'long life'
end as product_life_status

from staging_table
;

select product_life_status,count(*) as total,
round(count(*)*100/sum(count(*)) over(),2) as percentage
from(select *,
case
when `Shelf_Life(days)` between 0 and 7 then 'very short life'
when `Shelf_Life(days)` between 8 and 30 then 'short life'
when `Shelf_Life(days)` between 31 and 90 then 'medium life'
when `Shelf_Life(days)`>90 then 'long life'
end as product_life_status

from staging_table) as th
group by product_life_status;

-- 57.27% of products are short life product
-- 18.54 of product are medium life product
-- 18.06 of product are very short life product
-- 6.13% of product are long life product


select Storage_Condition, count(*) as total,
 round(count(*)*100/sum(count(*)) over(),2) as percentage
 from staging_table
 group by Storage_Condition
 order by total desc;
 
-- 56.86% of the goods have to be refrigerated
-- 23.93% of the goods have to be frozen
-- 9.29% of the gooods gave to be ambient
-- 5.20 of the goods have to be in polythene packet condition
-- 4.72 of goods have to be in tetra pack condition

select Product_Name,Brand,product_life_status,count(*) as total,
round(count(*)*100/sum(count(*)) over(),2) as percentage
from(select *,
case
when `Shelf_Life(days)` between 0 and 7 then 'very short life'
when `Shelf_Life(days)` between 8 and 30 then 'short life'
when `Shelf_Life(days)` between 31 and 90 then 'medium life'
when `Shelf_Life(days)`>90 then 'long life'
end as product_life_status

from staging_table) as th
group by Product_Name,Brand,product_life_status
order  by product_life_status;

-- Ghee is the only long life product
-- Cheese,Butter,Ghee are the medium life product
-- Ice Cream,Milk,Yogurt,Buttermilk,Paneer,Lassi,Butter,Cheese are the short life product
-- Curd,Milk


-- the final dataset
 select *,
 CASE
 when `Quantity_in_tock(liters/kg)`>`Minimum_Stock_Threshold(liters/kg)` then "Suffisant Stock"
 when `Quantity_in_tock(liters/kg)`<`Minimum_Stock_Threshold(liters/kg)` then "Stock below minimum stock"
 when `Quantity_in_tock(liters/kg)`=0 then "out of stock"
 end as stock_status,
 case
when `Shelf_Life(days)` between 0 and 7 then 'very short life'
when `Shelf_Life(days)` between 8 and 30 then 'short life'
when `Shelf_Life(days)` between 31 and 90 then 'medium life'
when `Shelf_Life(days)`>90 then 'long life'
end as product_life_status
from staging_table ;

CREATE TABLE `staging_table2` (
  `Location` text,
  `Total_Land_Area(acres)` double DEFAULT NULL,
  `Number_of_Cows` int DEFAULT NULL,
  `Farm_Size` text,
  `Date` text,
  `Product_ID` int DEFAULT NULL,
  `Product_Name` text,
  `Brand` text,
  `Quantity(liters/kg)` double DEFAULT NULL,
  `Price_per_Unit` double DEFAULT NULL,
  `Total_Value` double DEFAULT NULL,
  `Shelf_Life(days)` int DEFAULT NULL,
  `Storage_Condition` text,
  `Production_Date` text,
  `Expiration_Date` text,
  `Quantity_Sold(liters/kg)` int DEFAULT NULL,
  `Price_per_Unit(sold)` double DEFAULT NULL,
  `Approx_Total_Revenue(INR)` double DEFAULT NULL,
  `Customer_Location` text,
  `Sales_Channel` text,
  `Quantity_in_tock(liters/kg)` int DEFAULT NULL,
  `Minimum_Stock_Threshold(liters/kg)` double DEFAULT NULL,
  `Reorder_Quantity(liters/kg)` double DEFAULT NULL,
  stock_status text,
  product_life_status text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

insert into staging_table2
 select *,
 CASE
 when `Quantity_in_tock(liters/kg)`>`Minimum_Stock_Threshold(liters/kg)` then "Suffisant Stock"
 when `Quantity_in_tock(liters/kg)`<`Minimum_Stock_Threshold(liters/kg)` then "Stock below minimum stock"
 when `Quantity_in_tock(liters/kg)`=0 then "out of stock"
 end as stock_status,
 case
when `Shelf_Life(days)` between 0 and 7 then 'very short life'
when `Shelf_Life(days)` between 8 and 30 then 'short life'
when `Shelf_Life(days)` between 31 and 90 then 'medium life'
when `Shelf_Life(days)`>90 then 'long life'
end as product_life_status
from staging_table ;

select *
from staging_table2
limit 10;
