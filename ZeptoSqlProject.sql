create database zeptodb;
use zeptodb;


create table zepto(
Category varchar(120),
ProductName varchar(120),
MRP int,
DiscountPercent int,
AvailableQuantity int,
DiscountedSellingPrice int,
WeightInGms int,
OutOfStock varchar(50),
Quantity int
);
#add id column
ALTER TABLE zepto
ADD COLUMN id INT AUTO_INCREMENT PRIMARY KEY;

select * from zepto;

# difference type of category
select distinct (Category) as category 
from zepto 
order by category;

# product count outofstock and not
select OutOfStock , count(id) as Count_OutOfStock
from zepto
group by OutOfStock;

select count(id) from zepto;

select ProductName , count(id) as NumberOfTime
from zepto
group by ProductName
having NumberOfTime > 1
order by NumberOfTime desc;


select * from zepto
where MRP = 0 or DiscountedSellingPrice = 0;

SET SQL_SAFE_UPDATES = 0;

delete  from zepto
where MRP=0;



update zepto
set MRP = MRP/100,
DiscountedSellingPrice = DiscountedSellingPrice/100;

select * from zepto;


#Found top 10 best-value products based on discount percentage :
 select distinct ProductName , MRP , DiscountPercent
 from zepto
order by DiscountPercent desc limit 10;



#Identified high-MRP products that are currently out of stock :
 
 select distinct ProductName , MRP from zepto 
 where OutOfStock = 'True'
 order by MRP desc;


#Estimated potential revenue for each product category :
select Category ,
sum(DiscountedSellingPrice * AvailableQuantity) as Total_Revenue 
from zepto 
group by Category
order by Total_Revenue;


#Filtered expensive products (MRP > ₹500) with discount less then 10% :
 select ProductName , MRP , DiscountPercent
 from zepto where MRP > 500 and DiscountPercent <10
 order by MRP desc, DiscountPercent desc ;
 

#Ranked top 5 categories offering highest average discounts :
select  Category , 
round(avg(DiscountPercent),2) as Avg_Discount
from zepto
group by Category
order by Avg_Discount desc
limit 5;

#find the price per gram product above 100g and sort by best value :
 select distinct ProductName , WeightInGms ,  DiscountedSellingPrice,
 Round(DiscountedSellingPrice/WeightInGms,2) as Price_Per_Gram
 from zepto
 where WeightInGms >= 100
 order by Price_Per_Gram;
 
 
#Grouped products based on weight into Low, Medium, and Bulk categories:
select distinct ProductName , WeightInGms ,
case when weightInGms < 1000 then 'Low'
     when WeightInGms <5000 then 'Medium'
     else 'Bulk'
     end as Weight_Category
     from zepto;
     


#Measured total inventory weight per  category:
select Category, 
sum(WeightInGms * AvailableQuantity) as Total_Weight
from zepto
group by Category
order by Total_Weight;

