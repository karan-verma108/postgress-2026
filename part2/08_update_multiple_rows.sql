SELECT name, category, price, is_active FROM products WHERE category = 'Audio' LIMIT 5;

UPDATE products SET price = price + 10 WHERE category = 'Audio';

SELECT name, category, price, is_active FROM products WHERE category = 'Audio' LIMIT 5;

-- mark false (is_active as out of stock true)

UPDATE products SET is_active = FALSE WHERE category = 'Audio';  -- ideally i must have here a stock column & if stock is 0 then only i should have set is_active false for every product like that

SELECT name, category, price, is_active FROM products WHERE category = 'Audio' LIMIT 5;
