
CREATE DATABASE blog;
USE blog;

-- users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

-- posts table
CREATE TABLE posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    content TEXT,
    user_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- comments table
CREATE TABLE comments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    content TEXT,
    post_id INT,
    user_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);


-- USERS
INSERT INTO users (name, email) VALUES
('Alice', 'alice@example.com'),
('Bob', 'bob@example.com'),
('Charlie', 'charlie@example.com'),
('Diana', 'diana@example.com'),
('Ethan', 'ethan@example.com'),
('Fiona', 'fiona@example.com'),
('George', 'george@example.com'),
('Hannah', 'hannah@example.com'),
('Ian', 'ian@example.com'),
('Jasmine', 'jasmine@example.com'),
('Kevin', 'kevin@example.com'),
('Laura', 'laura@example.com'),
('Mike', 'mike@example.com'),
('Nina', 'nina@example.com'),
('Oscar', 'oscar@example.com');

-- POSTS
INSERT INTO posts (title, content, user_id) VALUES

('First Post', 'Hello World!', 1),
('Another Post', 'Welcome back!', 2),
('user post','hi there',3),
('Tech News', 'Today in tech...', 3),
('other post','just a post',3),
('Travel Diaries', 'Visited Paris...', 4),
('Recipe Share', 'Best pasta ever...', 5),
('Fitness Tips', 'Stay healthy with...', 6),
('Book Review', 'Loved this book...', 7),
('Music Update', 'New album out...', 8),
('Coding Guide', 'Learn PHP basics...', 9),
('Daily Motivation', 'Believe in yourself...', 10),
('Gaming News', 'Latest updates...', 11),
('Photography Tips', 'Better lighting ideas...', 12),
('Art Corner', 'New painting styles...', 13),
('Movie Review', 'Great plot twists...', 14),
('Science Facts', 'Did you know...', 15);

-- COMMENTS
INSERT INTO comments (content, post_id, user_id) VALUES
('Nice post!', 1, 2),
('Thanks for sharing.', 2, 1),
('Interesting read.', 3, 4),
('Loved it!', 4, 5),
('Great advice.', 5, 6),
('Very helpful.', 6, 7),
('Awesome content.', 7, 8), 
('Thanks for the tips.', 8, 9),
('This helped me a lot.', 9, 10),
('Good job!', 10, 11),
('Cool update.', 11, 12),
('Well explained.', 12, 13),
('Loved your style.', 13, 14),
('Nice review.', 14, 15),
('Learned something new.', 15, 1);
