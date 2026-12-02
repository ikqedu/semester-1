.headers on
.mode column

-- Bronze
select * from drivers;

select name, price from menu_items
    where restaurant_id = (select restaurant_id from restaurants 
                            where name = 'Bangkok Garden'
                            );

select name from restaurants
    where cuisine = 'Indian';

select count(*) from customers;

-- Silver
select name, price from menu_items 
    where is_vegetarian = 1
    and price <= 8
    order by price;

select name,hygiene_rating, postcode from restaurants
    where hygiene_rating < 4
    order by hygiene_rating

-- 53 customers, the email should be sent
select name, email from customers
    where email like '%leeds.ac.uk';

select * from orders
    where status = 'cancelled'
    order by order_time desc
    limit 10;

select name, price from menu_items
    where restaurant_id = 4
    and is_vegetarian = 1;
select name, price from menu_items
    where restaurant_id = 4
    order by price desc
    limit 1;

select name, price from menu_items;

-- First query has order/limit after where
-- Second query does not order at all
select name, price from menu_items
    where is_vegetarian = 1
    order by price
    limit 5;

-- Returns all items of the lowest tied price
select name, price, is_vegetarian from menu_items
    where price = (
        select price from menu_items
        order by price
        limit 1
        );

-- 178/1300
select count(*) as "after_9pm" from orders
    where time(order_time) > '21:00'; 

select count(*) as "total_orders" from orders;
    