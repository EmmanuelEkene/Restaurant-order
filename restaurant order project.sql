-- Viewing menu items ------------------------------------------------------------------------------------

select *
from menu_items;

-- Total number of menu items

select count(*) total_menu_items
from menu_items;

-- The least and most expensive menu items

select  *
from menu_items
order by price; -- least expensive

select  *
from menu_items
order by price desc; -- most expensive

-- ï»¿menu_item_id as menu_item_id

-- How many dishes are in each category

select  category, count(ï»¿menu_item_id) num_dishes
from menu_items
group by category;

-- Average dish price within each category
select  category, avg(price) avg_dish_price
from menu_items
group by category;

-- Italian dishes on the menu

select  count(*)
from menu_items
where category = 'Italian'
;

-- Least and most expensive italian dishes on the menu

select *
from menu_items
where category = 'Italian'
order by price ;     -- least expensive

select *
from menu_items
where category = 'Italian'
order by price desc;     -- most expensive


-- View order details -------------------------------------------------------------------------------

select *
from order_details;

-- Date range of table

select min(order_date), max(order_date)
from order_details;

-- Total number of orders made within this range

select count( distinct order_id) total_orders
from order_details;

-- Total number of items ordered within this range

select count(*) total_items_ordered 
from order_details;

-- Which order has the most number of items

select order_id, count(item_id) total_items
from order_details
group by order_id
order by total_items desc;

-- How many orders have more than 12 items
with cte_num_orders as
(select order_id, count(item_id) total_items
from order_details
group by order_id
having total_items > 12) 

select count(*) orders_12items_above
from cte_num_orders;


-- Analyzing customer behaviour ------------------------------------------------------------------------------

-- Joining both tables

select *
from order_details det
left join menu_items menu
	on det.item_id = menu.ï»¿menu_item_id;

-- What were the least and most ordered items? What category were they in?

select item_name,category, item_id, count(item_id) ordered_item
from order_details det
left join menu_items menu
	on det.item_id = menu.ï»¿menu_item_id
group by item_name,category, item_id order by ordered_item desc; -- most ordered items

select item_name,category, item_id, count(item_id) ordered_item
from order_details det
left join menu_items menu
	on det.item_id = menu.ï»¿menu_item_id
group by item_name,category, item_id order by ordered_item ; -- least ordered items

-- Top 5 orders that spent the most money

select order_id, sum(price) total_spend
from order_details det
left join menu_items menu
	on det.item_id = menu.ï»¿menu_item_id
group by order_id
order by total_spend desc
limit 5;


-- Details of highest spend order and insights from it

select category, count(category)
from order_details det
left join menu_items menu
	on det.item_id = menu.ï»¿menu_item_id
where order_id = 440
group by category
;

select category, sum(price) total_spent_per_category
from order_details det
left join menu_items menu
	on det.item_id = menu.ï»¿menu_item_id
where order_id = 440
group by category
;

-- Details of top 5 highest spend orders and insights from them

select order_id, category, count(category)
from order_details det
left join menu_items menu
	on det.item_id = menu.ï»¿menu_item_id
where order_id in (440, 2075, 1957, 330, 2675)
group by order_id, category
;



























































































