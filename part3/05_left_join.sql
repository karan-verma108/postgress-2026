-- LEFT JOIN includes all rows from left table,
-- if the right table has matching data, postgres includes that, otherwise it shows null 

SELECT posts.title post_title, COALESCE(comments.body, 'no comment added') comment FROM posts LEFT JOIN comments ON posts.id = comments.post_id;