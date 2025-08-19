use blinket_database;

select * from blinket_data;

select count(*) from blinket_data;

-- we  have to do same to all text like in this dataset in many places low fat = Lw, regular = reg

update blinket_data 
set Item_Fat_Content = 
case 
when Item_Fat_Content IN ('LF','low fat') then 'Low Fat'
when Item_Fat_Content = 'reg' then 'Regular'
Else Item_Fat_Content
end;

-- for check change done or not
select distinct(Item_Fat_Content) from blinket_data; 



			-- Total sales
select Cast(sum(Sales)/1000000 as decimal(10,2)) as total_sales_Millions
from blinket_data;

			-- total_sales from Low_fat
select Cast(sum(Sales)/1000000 as decimal(10,2)) as total_sales_mill_LF
 from blinket_data where Item_Fat_Content = "Low Fat";
 
			 -- total LF sales in year
select Cast(sum(Sales)/1000000 as decimal(10,2)) as total_sale_year
from blinket_data where Outlet_Establishment_Year = 2022;



				-- Avg Sales
select cast(avg(Sales) as decimal(10,2)) as Avg_Sales from blinket_data;



				-- number of items
select count(*)as Number_Of_Items from blinket_data;



			 -- finding avg rating
select Cast(avg(Rating) as decimal(10,2)) as Avg_Rating from blinket_data;


select Item_Fat_Content,
 cast(sum(sales)/1000 as decimal(10,2)) as Total_sales_Thousand,
 cast(avg(Sales) as decimal(10,2)) as Avg_Sales,
 count(*) As number_of_items,
 Cast(avg(Rating) as decimal(10,2)) as Avg_Rating
from blinket_data 
where Outlet_Establishment_Year = 2022
group by Item_Fat_Content
order by total_sales_Thousand desc;


		-- total sale by item type 
select Item_Type,
 cast(sum(sales)/1000 as decimal(10,2)) as Total_sales_Thousand,
 cast(avg(Sales) as decimal(10,2)) as Avg_Sales,
 count(*) As number_of_items,
 Cast(avg(Rating) as decimal(10,2)) as Avg_Rating
from blinket_data 
where Outlet_Establishment_Year = 2022
group by Item_Type
order by total_sales_Thousand desc
Limit 5;			-- give top 5 and bottom five depends on order by 



			-- fat content by outlet for total sales

select outlet_Location_Type , Item_Fat_Content,
CAST(sum(Sales) as decimal(10,2)) as total_sales,
cast(avg(sales) as  decimal(10,2)) as Avg_sales,
count(*) as No_Of_items,
Cast(avg(Rating) as decimal(10,2)) as Avg_Rating
from blinket_data
group by Outlet_location_Type, Item_Fat_content
order by Total_sales Asc;



			 -- sales by year
select Outlet_Establishment_Year,
CAST(sum(Sales) as decimal(10,2)) as total_sales,
cast(avg(sales) as  decimal(10,2)) as Avg_sales,
count(*) as No_Of_items,
Cast(avg(Rating) as decimal(10,2)) as Avg_Rating
from blinket_data
group by Outlet_Establishment_Year
order by Total_sales desc;



-- percantage of sales
select 
Outlet_size,
		cast(sum(Sales) as decimal(10,2)) as Total_Sales,
		Cast((sum(Sales)*100.0 / sum(sum(Sales)) Over()) as
decimal (10,2)) as sales_Percantage
from blinket_data
group by Outlet_size
order by Total_Sales desc;

 
			 -- sales by outlet locations
select Outlet_Location_Type,
		Cast(sum(sales) as decimal(10,2)) as total_sales,
		Cast(avg(sales) as decimal(10,2)) as Avg_sales,
        Cast((sum(Sales)*100.0 / sum(sum(Sales)) Over()) as decimal (10,2)) as sales_Percantage,
        count(*) as no_of_items,
        cast(avg(Rating) as decimal(10,2)) as avg_rating
from blinket_data 
group by Outlet_Location_Type
order by  total_sales desc;

 
 
			-- all metrics of outlet type 

select Outlet_Type,
		Cast(sum(sales) as decimal(10,2)) as total_sales,
		Cast(avg(sales) as decimal(10,2)) as Avg_sales,
        Cast((sum(Sales)*100.0 / sum(sum(Sales)) Over()) as decimal (10,2)) as sales_Percantage,
        count(*) as no_of_items,
        cast(avg(Rating) as decimal(10,2)) as avg_rating
from blinket_data 
group by Outlet_Type
order by  total_sales desc;

