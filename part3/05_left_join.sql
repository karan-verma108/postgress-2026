-- LEFT JOIN includes all rows from left table,
-- if the right table has matching data, postgres includes that, otherwise it shows null 

-- All posts with their comments: Show every post_title and its comment body, 
-- making sure posts with 0 comments (like 'Database Indexing Guide') still appear.
-- SELECT posts.title post_title, comments.body comment FROM posts LEFT JOIN comments ON posts.id = comments.post_id;

-- Posts with no comments: Modify #1 to return only the post_title of posts that have zero comments.
-- SELECT posts.title post_title, comments.body comment FROM posts LEFT JOIN comments 
-- ON posts.id = comments.post_id WHERE comments.id IS NULL;

-- Clean up NULLs: Show every post_title and its comment body, 
-- but display 'No comments yet' instead of NULL for posts without comments.
-- SELECT posts.title post_title, COALESCE(comments.body, 'no comments yet') comment FROM posts LEFT JOIN comments 
-- ON posts.id = comments.post_id;

-- Find unused tags: Write a query using tags and post_tags to find any tag_name that isn't attached to any post. 
-- (Even if your current sample data returns 0 rows, this is a classic real-world pattern.)
-- SELECT tags.name unused_tag FROM tags LEFT JOIN post_tags ON tags.id = post_tags.tag_id WHERE post_tags.post_id IS NULL;

-- The ON vs. WHERE trap: Show all users alongside the titles of their published posts. Users who have no published posts 
-- (like Meera and Priya, who only has a draft) must still appear in the 
-- result with NULL for the title.(Hint: If you put posts.status = 'published' in WHERE, 
-- it will accidentally filter out Meera and Priya. Think about where that condition belongs instead.)

-- SELECT users.name user_name , posts.title published_posts FROM users LEFT JOIN posts ON users.id = posts.user_id
-- AND posts.status = 'published';

-- 3-table LEFT JOIN: Join users, posts, and comments to show user_name, post_title, 
-- and comment body—keeping all users (even with 0 posts) and all posts (even with 0 comments).

-- SELECT users.name user_name, posts.title post_title, comments.body comment FROM users LEFT JOIN posts ON users.id = posts.user_id
-- LEFT JOIN comments ON posts.id = comments.post_id;