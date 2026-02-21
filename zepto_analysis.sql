create database zeepto;

use zeepto;


select *
from zepto_v2
limit 10;

ALTER TABLE zepto_v2
ADD COLUMN uid INT NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST;

select *
from zepto_v2;

select *
from zepto_v2
where name is null
or
Category is null
or
mrp is null
or
discountPercent is null
or
availableQuantity is null
or
discountedSellingPrice is null
or
weightInGms is null
or
outOfStock is null
or
quantity is null;

select distinct
	category
from zepto_v2
order by category;

select *
from zepto_v2
limit 10;


select
	outofstock,
    count(uid)
from zepto_v2
group by outofstock;

-- product name present multiple times

select
	name,
    count(uid) as "number of uid"
from zepto_v2
group by name
having count(uid) > 1
order by count(uid) desc;

-- Data cleaning --

-- product with price = 0

select *
from zepto_v2
where mrp = 0
or
discountedsellingprice = 0;

delete from zepto_v2
where mrp = 0;

-- convent paise to rupees

update zepto_v2
set mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0;

select
	mrp,
    discountedsellingprice
from zepto_v2;

-- Q1. Find the top 10 best-value products based on the discount percentage.

select distinct
	name,
    mrp,
    discountpercent
from zepto_v2
order by discountpercent desc
limit 10;

-- Q2. What are the Products with High MRP but Out of Stock

select distinct
	name,
    mrp
from zepto_v2
where outofstock = 'True'
and
mrp > 300
order by mrp desc;

-- Q3. Calculate Estimated Revenue for each category

select
	category,
    sum(discountedsellingprice * availablequantity) as total_revenue
from zepto_v2
group by category
order by total_revenue;
    
-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%

select distinct
	name,
    mrp,
    discountpercent
from zepto_v2
where mrp > 500
and
discountpercent < 10
order by mrp desc, discountpercent desc;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.

select
	category,
    round(avg(discountpercent),2) as avg_discount
from zepto_v2
group by category
order by avg_discount desc
limit 5; 

-- Q6. Find the price per gram for products above 100g and sort by best value.

select distinct
	name,
    discountedsellingprice,
    weightingms,
    round(discountedsellingprice / weightingms,2) as price_per_grm
from zepto_v2
where weightingms >=  100
order by price_per_grm;

-- Q7. Group the products into categories like Low, Medium, Bulk.

select distinct
	name,
    weightingms,
    case when weightingms < 1000 then 'low'
		when weightingms < 5000 then 'medium'
        else 'bulk'
	end as weight_category
from zepto_v2;

-- Q8. What is the Total Inventory Weight Per Category

select
	category,
    sum(weightingms * availablequantity) as total_weight
from zepto_v2
group by category
order by total_weight;