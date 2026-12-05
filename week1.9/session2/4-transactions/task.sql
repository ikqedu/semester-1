.headers on
.mode box

begin;
insert into orders (customer_id, restaurant_id)
    values (56, 8);

insert into menu_items (restaurant_id, name, price, is_vegetarian)
    values (8, 'The Mbappe Special', 100.00, 0);

select * from orders
    order by order_id desc
    limit 1;

select * from menu_items
    order by item_id desc
    limit 1;

commit;

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries
