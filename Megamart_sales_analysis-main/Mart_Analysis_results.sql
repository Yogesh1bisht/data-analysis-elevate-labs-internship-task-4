-- Future engineering -- 

-- time_of_date
Select time,
 (case 
    when `time` between "00:00:00" and "12:00:00" then "Morning"
    when `time` between "12:01:00" and "16:00:00" then "Afternoon"
    else "Evening"
  end
 )as Time_of_date
from sale;

alter table sale 
add column time_of_day varchar(20);

update sale 
set time_of_day = (case 
    when `time` between "00:00:00" and "12:00:00" then "Morning"
    when `time` between "12:01:00" and "16:00:00" then "Afternoon"
    else "Evening"
  end
);

select * from sale;

-- day_name
select date,
dayname(date)
from sale;

alter table sale
add column day_name varchar(10);

update sale 
set day_name = dayname(date);

-- month_name
select date,
monthname(date)
from sale;

alter table sale
add column month_sale varchar(10);

update sale
set month_sale=monthname(date);

select * from sale;

-- Exploratory Data Analysis (EDA) -- 
 
 -- Product -- 
 
 -- How many unique cities does the data have?
 select distinct city from sale;
 
-- In which city is each brach ?
select distinct city ,branch
from sale;

-- How many unique product lines does the data have ?
select distinct product_line 
from sale;

-- What is the most common payment method -- 
select payment_method,count(Payment_method) as count 
from sale
group by Payment_method
order by count desc;

-- What is the most selling product lines ?
select product_line,count(Product_line) as count
from sale
group by Product_line
order by count desc;

-- what is the total revenue by month?
select month_sale,sum(total) as total_revenue
from sale
group by month_sale
order by total_revenue;

-- What month has the largest COGS?
select month_sale, sum(cogs) as sales
from sale
group by month_sale
order by sales desc;

-- Which product line has the largest revenue?
select product_line , sum(total) as total
from sale
group by Product_line
order by total desc;

-- Which city have the largest revenue
select city, sum(total) as revenue
from sale 
group by city 
order by revenue desc;

-- Which product line has the highest VAT?
select product_line, sum(vat) as total_VAT
from  sale
group by Product_line
order by Total_VAT desc;

-- Which branch sold more products  than average product sold?
select distinct branch, round(avg(quantity),1) as avg_product_sold
from sale
group by branch
having round(avg(quantity),1) > (select round(avg(quantity),1) from sale);

select round(avg(quantity),1) from sale;

-- What is the common product line by gender ?
select gender, product_line ,count(Product_line) as cnt
from sale 
group by gender,product_line
order by cnt desc;

-- What is the average rating of each product line?
select product_line , round(avg(rating),2) as avg_rating
from sale
group by Product_line
order by avg_rating desc;

