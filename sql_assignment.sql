CREATE DATABASE social_media_db;

CREATE TABLE users(
   users_id SERIAL PRIMARY KEY,
   username VARCHAR (50) UNIQUE,
   email VARCHAR (100) UNIQUE,
   full_name VARCHAR (100),
);
ALTER TABLE users
ADD COLUMN created_at TIMESTAMP DEFAULT
CURRENT_TIMESTAMP;

INSERT INTO users(username,email,full_name)
VALUES ('alice', 'alice@gmail.com','Alice Muthoni'),
       ('brian', 'brian@gmail.com', 'Brian Kamau'),
       ('carol', 'carol@gmail.com', 'Carol Achieng'),
       ('david', 'david@gmail.com', 'David Mwangi'),
       ('eve', 'eve@gmail.com', 'Eve Njeri');
	   
SELECT * FROM users;

/*Usernames starting with a*/
SELECT * FROM users
WHERE username LIKE 'a%';


/*Total users*/
SELECT COUNT(*) AS total_users FROM users;

/*Update a user's full name*/
UPDATE users
SET full_name = 'Alice Wanjiku Mwangi'
WHERE users_id = 1;


CREATE TABLE posts(
  post_id SERIAL PRIMARY KEY,
  user_id INT REFERENCES users (user_id),
  content TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT
CURRENT_TIMESTAMP
);

INSERT INTO posts (user_id, content)
VALUES  (1, 'Hello everyone! Welcome to my page.'),
        (2, 'Today I am learning SQL.'),
        (3, 'Enjoying a beautiful day!'),
        (4, 'Working on a new project.'),
        (5, 'Happy weekend everyone!'),
        (1, 'Technology makes life easier.'),
        (2, 'Never stop learning.'),
        (3, 'Stay positive and keep going.');

SELECT * FROM posts;

/*Display posts fom user1*/
SELECT * FROM posts
WHERE user_id = 1;

 /*Posts created after a specific date*/
SELECT * FROM posts
WHERE created_at > '2026-01-01';


/*Posts in descending creation date*/
SELECT * FROM posts
ORDER BY created_at DESC;


 /*Total posts*/
SELECT COUNT(*) AS total_posts FROM posts;

/*Update a post*/
UPDATE posts
SET content = 'I am learning PostgreSQL!'
WHERE post_id = 1;

/*Delete a post*/
DELETE FROM posts
WHERE post_id = 8;


CREATE TABLE comments (
  comment_id SERIAL PRIMARY KEY,
  post_id INT REFERENCES posts(post_id) ON DELETE CASCADE,
  users_id INTEGER REFERENCES users(users_id),
  comment_text 	TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT
  CURRENT_TIMESTAMP
  );
  
  INSERT INTO comments (post_id, users_id, comment_text)
VALUES (1, 2, 'Welcome Alice!'),
       (1, 3, 'Nice post!'),
       (2, 1, 'I agree with you.'),
       (2, 4, 'SQL is interesting.'),
       (3, 5, 'Beautiful indeed!'),
       (4, 2, 'Good luck with your project.'),
       (5, 1, 'Enjoy your weekend!'),
       (6, 3, 'Technology is amazing.'),
       (7, 4, 'Keep practicing!'),
       (8, 5, 'Great motivation!');

 SELECT * FROM comments;

 /*Total comments*/
SELECT COUNT(*) AS total_comments FROM comments;

/*Delete a comment*/
DELETE FROM comments
WHERE comment_id = 10;


CREATE TABLE likes (
    like_id SERIAL PRIMARY KEY,
    post_id INTEGER REFERENCES posts(post_id) ON DELETE CASCADE,
    users_id INT REFERENCES users(users_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (post_id, users_id)
);

INSERT INTO likes (post_id, users_id)
VALUES(1, 2),
      (1, 3),
      (2, 1),
      (2, 4),
      (3, 2),
      (3, 5),
      (4, 1), 
      (5, 3 ),
      (6, 4),
      (7, 5),
      (8, 1),
      (8, 2);

SELECT * FROM likes;



/*Add a bio column*/
ALTER TABLE users
ADD COLUMN bio TEXT;

/*Add profile pic column*/
ALTER TABLE users
ADD COLUMN profile_picture VARCHAR (250);

*/increase usernamelegnth*/
ALTER TABLE users
ALTER COLUMN username TYPE VARCHAR (100);


/*Display usernames and total posts,including users with zero posts*/

SELECT
    users.username,
    COUNT(posts.post_id) AS total_posts
FROM users
LEFT JOIN posts
ON users.users_id = posts.user_id
GROUP BY users.users_id, users.username;


/*Display five most liked posts*/

SELECT
    posts.content,
    users.username,
    COUNT(likes.like_id) AS total_likes
FROM posts
INNER JOIN users
ON posts.user_id = users.users_id
LEFT JOIN likes
ON posts.post_id = likes.post_id
GROUP BY posts.post_id, posts.content, users.username
ORDER BY total_likes DESC
LIMIT 5;


/*Find users who have never created posts*/

SELECT users.*
FROM users
LEFT JOIN posts
ON users.users_id = posts.user_id
WHERE posts.post_id IS NULL;


/*Display usernames, posts and comments*/

SELECT
    users.username,
    posts.content,
    comments.comment_text
FROM users
INNER JOIN posts
ON users.users_id = posts.user_id
INNER JOIN comments
ON posts.post_id = comments.post_id;



























