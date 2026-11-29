-- LIKE -> case sensitive
-- ILIKE -> case insensitive
-- % -> any number of characters
-- -- -> exactly one char

-- SELECT name, price FROM products WHERE name LIKE '%s25'; -- search name that ends with s25

-- SELECT name, price FROM products WHERE name LIKE 's25%'; -- search name that starts with s25

-- SELECT name, price FROM products WHERE name LIKE '%s25%'; -- search name where s25 can be anywhere in that name

-- SELECT category FROM products WHERE category ILIKE 'ELEC%'; -- case insensitive , returns all categories starting with elec/ELEC/Elect

-- SELECT name, category FROM products WHERE name ILIKE '%less%' OR name ILIKE '%blue%';

-- USING IN (to check values which are included in a list)
-- SELECT name, category FROM products WHERE category IN ('Audio', 'phones'); -- this is similar to SELECT name, category FROM products WHERE category = 'Audio' OR category = 'phones';

-- USING NOT IN (to check values which are not included in a list)
-- SELECT name, category FROM products WHERE category NOT IN ('Audio', 'phones'); -- this is similar to SELECT name, category FROM products WHERE category = 'Audio' OR category = 'phones';

-- USING BETWEEN (used as a range)
-- SELECT name, price FROM products WHERE price BETWEEN 10 AND 100; -- this is similar to SELECT name, price FROM products WHERE price >=10 AND price <= 100;

-- SELECT name, category, price FROM products WHERE category IN ('phones', 'Audio') AND price BETWEEN 10 AND 100;

-- NULL -> missing/unknown value (doesn't mean empty string)
-- IS NULL
-- IS NOT NULL

SELECT name, category FROM products WHERE category IS NOT NULL;

