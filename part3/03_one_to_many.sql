-- show all posts with their authors

-- SELECT users.name AS author_name, posts.title AS post_title, posts.status FROM users 
-- INNER JOIN posts ON users.id = posts.user_id ORDER BY users.name, posts.title; -- ON -> how two tables link together

-- INNER JOIN -> returns rows from two or more tables that have matching values in both tables.

-- Published posts with authors: Show the author_name,
-- post_title, and views for all published posts, sorted from highest views to lowest.
SELECT users.name AS author_name, posts.title AS post_title, posts.status, posts.views views
FROM users INNER JOIN posts ON posts.user_id = users.id WHERE posts.status = 'published' ORDER BY posts.views DESC;

-- SELECT posts.title, posts.views FROM posts WHERE posts.title ILIKE '%postgres%';

-- Search + pagination: Find all posts whose title contains the word 'postgres' (case-insensitive), 
-- and return only the top 2 most-viewed results.
-- SELECT posts.title AS post_title, posts.views AS views FROM posts WHERE posts.title ILIKE '%postgres%' ORDER BY posts.views DESC LIMIT 2;

-- Posts with comments: List each post_title alongside its comment body using an INNER JOIN.
-- SELECT posts.title post_title, comments.body comment FROM posts INNER JOIN comments ON posts.id = comments.post_id;

-- Find inactive users (LEFT JOIN): Show all users and their post titles—including users 
-- who have written 0 posts (their post title should show as NULL).
-- SELECT users.name user_name, posts.title post_title FROM users LEFT JOIN posts ON users.id = posts.user_id;

-- SELECT users.name user_name, COALESCE(posts.title, 'No posts yet') post_title FROM users LEFT JOIN posts ON users.id = posts.user_id;

-- Users with no posts: Modify query #4 to return only the names of users who have never written a post.
-- SELECT users.name user_name FROM users LEFT JOIN posts ON users.id = posts.user_id WHERE posts.title IS NULL;

-- Many-to-many join (3 tables): Show every post_title alongside its tag_name by joining posts, post_tags, and tags. 
-- Sort by post_title, then tag_name.
-- SELECT posts.title post_title, tags.name tag_name 
-- FROM posts INNER JOIN post_tags ON posts.id = post_tags.post_id 
-- INNER JOIN tags ON tags.id = post_tags.tag_id ORDER BY posts.title, tags.name ASC;

-- SELECT posts.title post_title, tags.name tag_name 
-- FROM posts INNER JOIN tags ON posts.id = tags.id ORDER BY posts.title, tags.name ASC; 
-- wrong bcoz here we're matching two different random ids from two different tables togher

-- Full write + verify: Use INSERT ... SELECT with RETURNING to add a new comment 'Great post!' to the post titled
-- 'UUID vs Serial Keys' and immediately return the new comment's id and body.
-- INSERT INTO comments (post_id, body)
-- SELECT id, 'Great post!' FROM posts WHERE posts.title = 'UUID vs Serial Keys'
-- RETURNING id, body;
