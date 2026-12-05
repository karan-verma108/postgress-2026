-- INNER JOIN -> returns only the matching rows from both the tables, with the help of a matching condition/rule

-- High-traffic posts with authors: Show author_name, post_title, and views for all 
-- posts that have more than 100 views, sorted from highest views to lowest.

-- SELECT users.name author_name, posts.title post_title, posts.views views FROM posts INNER JOIN users 
-- ON users.id = posts.user_id WHERE posts.views > 100 ORDER BY posts.views DESC;

-- Comments on published posts: Show post_title and comment body, but only for posts whose status is 'published'.

-- SELECT posts.title post_title, comments.body comment, posts.status status FROM posts INNER JOIN comments ON posts.id = comments.post_id WHERE
-- posts.status = 'published';

-- Who wrote the commented posts? Join users, posts, and comments to show author_name, post_title,
-- and comment body, sorted alphabetically by author_name.

-- SELECT users.name author_name, posts.title post_title, comments.body comment FROM users INNER JOIN posts ON
-- users.id = posts.user_id INNER JOIN comments ON posts.id = comments.post_id ORDER BY users.name ASC;

-- Posts with a specific tag: Join posts, post_tags, and tags to show post_title and views for all posts tagged with 'postgres'.

-- SELECT posts.title post_title, posts.views views, tags.name tag_name FROM post_tags INNER JOIN posts ON posts.id = post_tags.post_id
-- INNER JOIN tags ON tags.id = post_tags.tag_id WHERE tags.name = 'postgres';

-- Authors by tag: Join users, posts, post_tags, 
-- and tags to show author_name, post_title, and tag_name for every post tagged 'backend'.

-- SELECT users.name author_name, posts.title post_title, tags.name tag_name FROM users INNER JOIN posts
-- ON users.id = posts.user_id INNER JOIN post_tags ON posts.id = post_tags.post_id INNER JOIN tags ON post_tags.tag_id = tags.id 
-- WHERE tags.name = 'backend';

-- Unique active authors (DISTINCT): Use an INNER JOIN between users and posts to list the names of authors who have written at
-- least one 'published' post—making
-- sure each author's name appears only once even if they have multiple published posts.

-- SELECT DISTINCT users.name author_name FROM users INNER JOIN posts ON
-- users.id = posts.user_id WHERE posts.status = 'published';

