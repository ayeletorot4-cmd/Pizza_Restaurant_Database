DROP TABLE IF EXISTS pizza_toppings;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS toppings;
DROP TABLE IF EXISTS pizzas_menu;
DROP TABLE IF EXISTS custumer;

CREATE TABLE pizzas_menu(
id INTEGER PRIMARY KEY AUTOINCREMENT,
pizza_name TEXT,
base_price INTEGER
);

CREATE TABLE toppings (
topping_id INTEGER PRIMARY KEY AUTOINCREMENT,
topping_name TEXT,
price INTEGER
);
CREATE TABLE custumer(
id INTEGER PRIMARY KEY AUTOINCREMENT,
name TEXT
);
CREATE TABLE orders (
order_id INTEGER PRIMARY KEY AUTOINCREMENT,
customer_id INTEGER ,
order_date TEXT,
FOREIGN KEY (customer_id) REFERENCES custumer(id) );
 
CREATE TABLE order_items (
order_item_id INTEGER PRIMARY KEY AUTOINCREMENT,
order_id INTEGER,
pizza_id INTEGER,
quantity INTEGER,
base_price_at_order REAL CHECK (base_price_at_order >= 0),
final_price_at_order REAL CHECK (final_price_at_order >= 0),
FOREIGN KEY (ORDER_id) REFERENCES ORDERS(order_id),
FOREIGN KEY ( pizza_id ) REFERENCES pizzas_menu(id));

CREATE TABLE pizza_toppings (
order_item_id INTEGER,
topping_id INTEGER,
price_at_order REAL CHECK (price_at_order >= 0),
PRIMARY KEY (order_item_id, topping_id), 
FOREIGN KEY (order_item_id) REFERENCES order_items(order_item_id)
FOREIGN KEY (topping_id) REFERENCES toppings(topping_id) ) ;
