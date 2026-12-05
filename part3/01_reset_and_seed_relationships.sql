CREATE EXTENSION IF NOT EXISTS pgcrypto;

DROP TABLE IF EXISTS post_tags;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS users;


CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL
);

CREATE TABLE tags(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE posts(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    title TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'draft' CHECK (status IN ('draft', 'published')),
    views INTEGER NOT NULL DEFAULT 0 CHECK (views >=0)
);

CREATE TABLE comments(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    post_id UUID NOT NULL REFERENCES posts(id),
    body TEXT NOT NULL
);

CREATE TABLE post_tags(
    post_id UUID NOT NULL REFERENCES posts(id),
    tag_id UUID NOT NULL REFERENCES tags(id),
    PRIMARY KEY (post_id, tag_id)
);


-- 1. Insert users
INSERT INTO users (name) VALUES
    ('Aarav'),
    ('Priya'),
    ('Rohan'),
    ('Roy'),
    ('Meera');

-- 2. Insert tags
INSERT INTO tags (name) VALUES
    ('postgres'),
    ('sql'),
    ('backend'),
    ('tutorial');


-- using INSERT .. SELECT to fill/link data from one table to another bcoz we want the user id from the users table
INSERT INTO posts (user_id, title, status, views)
SELECT id, 'postgresql joined explained', 'published', 200 FROM users WHERE name = 'Priya';

INSERT INTO posts (user_id, title, status, views)
SELECT id, 'learn indexing', 'draft', 300 FROM users WHERE name = 'Meera';

INSERT INTO posts (user_id, title, status, views)
SELECT id, 'postgres apis with backend', 'published', 1000 FROM users WHERE name = 'Aarav';

INSERT INTO posts (user_id, title, status, views)
SELECT id, 'UUID vs Serial Keys', 'published', 2000 FROM users WHERE name = 'Rohan';

INSERT INTO comments (post_id, body)
SELECT id, 'very clear explain' FROM posts WHERE title = 'learn indexing';

INSERT INTO comments (post_id, body)
SELECT id, 'pls give more examples' FROM posts WHERE title = 'postgres apis with backend';

-- now creating a many:many relation in the junction table -> post_tags
INSERT INTO post_tags (post_id, tag_id)
SELECT p.id, t.id FROM posts AS p, tags AS t WHERE p.title = 'postgresql joined explained' AND t.name = 'postgres';

INSERT INTO post_tags (post_id, tag_id)
SELECT p.id, t.id FROM posts p, tags t WHERE p.title = 'postgres apis with backend' AND t.name = 'postgres';

INSERT INTO post_tags (post_id, tag_id)
SELECT p.id, t.id FROM posts p, tags t WHERE p.title = 'learn indexing' AND t.name = 'backend';

INSERT INTO post_tags(post_id, tag_id)
SELECT p.id, t.id FROM posts p, tags t WHERE p.title = 'postgresql joined explained' AND t.name = 'tutorial';

SELECT 'part 3 reduced database reset and sample data inserted successfully' AS message;