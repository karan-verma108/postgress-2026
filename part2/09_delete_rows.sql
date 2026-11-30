-- INSERT INTO products (name, category, price, is_active)

-- VALUES ('temp product', 'temp', 110, false);

SELECT name, price, is_active, category FROM products WHERE category = 'temp';

DELETE FROM products WHERE category = 'temp';

SELECT name, price, is_active, category FROM products WHERE category = 'temp';
