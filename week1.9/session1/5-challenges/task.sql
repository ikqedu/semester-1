.headers on
.mode column

select * from drivers;

select name, price from menu_items
    where restaurant_id = (select restaurant_id from restaurants 
                            where name = 'Bangkok Garden'
                            );

select name from restaurants
    where cuisine = 'Indian';

select count(*) from customers

-- Write your sql for each task here - you can use comment (start with --) 
    -- to add notes or number them. 
-- Remember your ; at the end of each query!
-- With multiple queries in the file, sql will run then one after the other 
    -- and print them all out, 
    -- so I recommend testing after each one.

