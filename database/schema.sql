-- ============================================
-- Online Quiz Application - Database Schema
-- ============================================

CREATE DATABASE IF NOT EXISTS quizapp;
USE quizapp;

DROP TABLE IF EXISTS user_badges;
DROP TABLE IF EXISTS results;
DROP TABLE IF EXISTS quiz_questions;
DROP TABLE IF EXISTS quizzes;
DROP TABLE IF EXISTS badges;
DROP TABLE IF EXISTS questions;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role ENUM('STUDENT', 'ADMIN') NOT NULL DEFAULT 'STUDENT',
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    question_text VARCHAR(500) NOT NULL,
    option_a VARCHAR(255) NOT NULL,
    option_b VARCHAR(255) NOT NULL,
    option_c VARCHAR(255) NOT NULL,
    option_d VARCHAR(255) NOT NULL,
    correct_option CHAR(1) NOT NULL,   -- 'A', 'B', 'C', or 'D'
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE
);

-- A Quiz is a named, timed assessment built from a curated set of questions
-- (rather than the student just getting N random questions from a category).
CREATE TABLE quizzes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    category_id INT NOT NULL,
    duration_minutes INT NOT NULL DEFAULT 10,
    description VARCHAR(500),
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE
);

-- Many-to-many: a quiz is made up of several questions,
-- and a question from the bank can be reused across multiple quizzes.
CREATE TABLE quiz_questions (
    quiz_id INT NOT NULL,
    question_id INT NOT NULL,
    PRIMARY KEY (quiz_id, question_id),
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE
);

-- Achievement definitions. A badge is auto-awarded when a student's score
-- percentage on a quiz meets or exceeds min_percentage.
CREATE TABLE badges (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    icon VARCHAR(10) NOT NULL DEFAULT '🏅',
    min_percentage INT NOT NULL
);

-- Records which badges a student has actually earned, and from which attempt.
CREATE TABLE user_badges (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    badge_id INT NOT NULL,
    quiz_id INT NOT NULL,
    earned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (badge_id) REFERENCES badges(id) ON DELETE CASCADE,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE
);

CREATE TABLE results (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    quiz_id INT NOT NULL,
    score INT NOT NULL,
    total_questions INT NOT NULL,
    attempted_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE
);

-- ============================================
-- Seed data
-- ============================================

-- Default admin login: admin@quiz.com / admin123
INSERT INTO users (name, email, password, role) VALUES
('Admin', 'admin@quiz.com', 'admin123', 'ADMIN');

INSERT INTO categories (name) VALUES
('Java'), ('Database (DBMS)'), ('General Aptitude');

-- Java questions (category_id = 1)
INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES
(1, 'Which keyword is used to inherit a class in Java?', 'implements', 'extends', 'inherits', 'super', 'B'),
(1, 'Which of these is not a Java primitive type?', 'int', 'float', 'String', 'boolean', 'C'),
(1, 'What is the default value of a boolean variable in Java?', 'true', 'false', '0', 'null', 'B'),
(1, 'Which method is the entry point of a Java application?', 'start()', 'run()', 'main()', 'init()', 'C'),
(1, 'Which collection class allows duplicate elements and maintains insertion order?', 'HashSet', 'ArrayList', 'TreeSet', 'HashMap', 'B');

-- DBMS questions (category_id = 2)
INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES
(2, 'Which SQL clause is used to filter grouped records?', 'WHERE', 'HAVING', 'GROUP BY', 'ORDER BY', 'B'),
(2, 'Which key uniquely identifies a record in a table?', 'Foreign Key', 'Candidate Key', 'Primary Key', 'Composite Key', 'C'),
(2, 'Which normal form removes transitive dependency?', '1NF', '2NF', '3NF', 'BCNF', 'C'),
(2, 'Which JOIN returns all rows from both tables, matched or not?', 'INNER JOIN', 'LEFT JOIN', 'RIGHT JOIN', 'FULL OUTER JOIN', 'D'),
(2, 'Which command is used to remove a table structure along with data?', 'DELETE', 'TRUNCATE', 'DROP', 'REMOVE', 'C');

-- Aptitude questions (category_id = 3)
INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES
(3, 'What is the next number in the series: 2, 4, 8, 16, ?', '18', '24', '32', '30', 'C'),
(3, 'If a train covers 60 km in 45 minutes, what is its speed in km/h?', '75', '80', '90', '85', 'C'),
(3, 'A shopkeeper marks up a product by 20% and gives a 10% discount. What is his net profit percentage?', '8%', '10%', '12%', '15%', 'A'),
(3, 'Find the odd one out: Square, Circle, Triangle, Cube', 'Square', 'Circle', 'Triangle', 'Cube', 'D'),
(3, 'If today is Monday, what day will it be after 100 days?', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'B');

-- Quizzes (one per category, built from that category's question bank)
INSERT INTO quizzes (title, category_id, duration_minutes, description) VALUES
('Java Basics Quiz', 1, 3, 'Covers core Java syntax, OOP basics, and collections.'),
('DBMS Fundamentals Quiz', 2, 3, 'Covers SQL clauses, keys, normalization, and joins.'),
('Aptitude Challenge', 3, 3, 'A mix of number series, speed-time-distance, and profit/loss problems.');

-- Map every question into its category's quiz (quiz_id 1 <-> Java questions 1-5, etc.)
INSERT INTO quiz_questions (quiz_id, question_id) VALUES
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5),
(2, 6), (2, 7), (2, 8), (2, 9), (2, 10),
(3, 11), (3, 12), (3, 13), (3, 14), (3, 15);

-- Badges, unlocked automatically based on score percentage on any quiz
INSERT INTO badges (name, description, icon, min_percentage) VALUES
('Bronze Achiever', 'Scored 50% or higher on a quiz.', '🥉', 50),
('Silver Scholar', 'Scored 75% or higher on a quiz.', '🥈', 75),
('Gold Master', 'Scored 90% or higher on a quiz.', '🥇', 90);
