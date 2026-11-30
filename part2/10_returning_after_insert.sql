-- RETURNING -> will return the affected row

-- INSERT INTO products(name, category, price, is_active)
-- VALUES('iphone duo', 'i-phone', 400000, true)
-- RETURNING id, name, category, created_at;

-- UPDATE products SET price = price + 100, is_active = FALSE WHERE id = '02f235b9-910b-4fff-98ae-3605ad732539'
-- RETURNING id, name, price, category, is_active, created_at;

DELETE FROM products WHERE id = '02f235b9-910b-4fff-98ae-3605ad732539' 
RETURNING *; -- returns every column back instead of manually writing each column's name

SELECT id, name FROM products WHERE id = '02f235b9-910b-4fff-98ae-3605ad732539';