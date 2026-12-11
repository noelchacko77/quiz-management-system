-- ============================================
-- Additional Sample Data for Online Quiz Application
-- Run this AFTER schema.sql has already been executed successfully.
-- Adds 2 more categories, 10 more questions, 2 more quizzes,
-- 1 more badge, and a demo student account with sample results/badges.
-- ============================================

USE quizapp;

-- ---------- More categories ----------
INSERT INTO categories (name) VALUES
('Web Development'),
('Data Structures & Algorithms');

-- ---------- Web Development questions (new category_id = 4) ----------
INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_option)
SELECT id, 'Which HTTP method is typically used to submit form data that changes server state?',
       'GET', 'POST', 'HEAD', 'OPTIONS', 'B'
FROM categories WHERE name = 'Web Development';

INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_option)
SELECT id, 'What does CSS stand for?',
       'Colorful Style Sheets', 'Cascading Style Sheets', 'Computer Style Sheets', 'Creative Styling Syntax', 'B'
FROM categories WHERE name = 'Web Development';

INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_option)
SELECT id, 'Which HTML tag is used to link an external stylesheet?',
       '<style>', '<css>', '<link>', '<script>', 'C'
FROM categories WHERE name = 'Web Development';

INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_option)
SELECT id, 'What is the correct file extension for a JavaScript file?',
       '.js', '.java', '.jsp', '.script', 'A'
FROM categories WHERE name = 'Web Development';

INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_option)
SELECT id, 'Which HTML tag is used to create a hyperlink?',
       '<link>', '<a>', '<href>', '<nav>', 'B'
FROM categories WHERE name = 'Web Development';

-- ---------- Data Structures & Algorithms questions (new category_id = 5) ----------
INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_option)
SELECT id, 'Which data structure follows First-In-First-Out (FIFO) order?',
       'Stack', 'Queue', 'Tree', 'Graph', 'B'
FROM categories WHERE name = 'Data Structures & Algorithms';

INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_option)
SELECT id, 'What is the time complexity of binary search on a sorted array?',
       'O(n)', 'O(n log n)', 'O(log n)', 'O(1)', 'C'
FROM categories WHERE name = 'Data Structures & Algorithms';

INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_option)
SELECT id, 'Which data structure is typically used to implement recursion internally?',
       'Queue', 'Stack', 'Heap', 'Linked List', 'B'
FROM categories WHERE name = 'Data Structures & Algorithms';

INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_option)
SELECT id, 'Which sorting algorithm has an average time complexity of O(n log n) but is not in-place?',
       'Bubble Sort', 'Insertion Sort', 'Merge Sort', 'Selection Sort', 'C'
FROM categories WHERE name = 'Data Structures & Algorithms';

INSERT INTO questions (category_id, question_text, option_a, option_b, option_c, option_d, correct_option)
SELECT id, 'In a Binary Search Tree, where are values smaller than the root stored?',
       'Right subtree', 'Left subtree', 'Root itself', 'Anywhere', 'B'
FROM categories WHERE name = 'Data Structures & Algorithms';

-- ---------- New quizzes built from the new question banks ----------
INSERT INTO quizzes (title, category_id, duration_minutes, description)
SELECT 'Web Development Basics', id, 3, 'Covers HTML, CSS, JavaScript, and HTTP fundamentals.'
FROM categories WHERE name = 'Web Development';

INSERT INTO quizzes (title, category_id, duration_minutes, description)
SELECT 'DSA Fundamentals', id, 3, 'Covers stacks, queues, searching, sorting, and binary search trees.'
FROM categories WHERE name = 'Data Structures & Algorithms';

-- Map every new question into its category's new quiz
INSERT INTO quiz_questions (quiz_id, question_id)
SELECT q.id, ques.id
FROM quizzes q
JOIN questions ques ON ques.category_id = q.category_id
JOIN categories c ON c.id = q.category_id
WHERE c.name = 'Web Development' AND q.title = 'Web Development Basics';

INSERT INTO quiz_questions (quiz_id, question_id)
SELECT q.id, ques.id
FROM quizzes q
JOIN questions ques ON ques.category_id = q.category_id
JOIN categories c ON c.id = q.category_id
WHERE c.name = 'Data Structures & Algorithms' AND q.title = 'DSA Fundamentals';

-- ---------- One more badge: a perfect-score achievement ----------
INSERT INTO badges (name, description, icon, min_percentage) VALUES
('Perfect Score', 'Scored a flawless 100% on a quiz.', '💯', 100);

-- ---------- A demo student account, so you have something to show besides admin ----------
-- Login: aditi@student.com / student123
INSERT INTO users (name, email, password, role) VALUES
('Aditi Sharma', 'aditi@student.com', 'student123', 'STUDENT');

-- ---------- Sample quiz attempts for the demo student ----------
-- Attempt 1: Java Basics Quiz, perfect score (5/5 = 100%)
INSERT INTO results (user_id, quiz_id, score, total_questions, attempted_on)
SELECT u.id, q.id, 5, 5, '2026-09-01 10:00:00'
FROM users u, quizzes q
WHERE u.email = 'aditi@student.com' AND q.title = 'Java Basics Quiz';

-- Attempt 2: DBMS Fundamentals Quiz, 4/5 = 80%
INSERT INTO results (user_id, quiz_id, score, total_questions, attempted_on)
SELECT u.id, q.id, 4, 5, '2026-09-02 11:00:00'
FROM users u, quizzes q
WHERE u.email = 'aditi@student.com' AND q.title = 'DBMS Fundamentals Quiz';

-- Attempt 3: DSA Fundamentals Quiz, 3/5 = 60%
INSERT INTO results (user_id, quiz_id, score, total_questions, attempted_on)
SELECT u.id, q.id, 3, 5, '2026-09-03 09:30:00'
FROM users u, quizzes q
WHERE u.email = 'aditi@student.com' AND q.title = 'DSA Fundamentals Quiz';

-- ---------- Badges the demo student would have earned from that first perfect attempt ----------
-- (Bronze, Silver, Gold, and Perfect Score all trigger at 100%)
INSERT INTO user_badges (user_id, badge_id, quiz_id)
SELECT u.id, b.id, q.id
FROM users u, badges b, quizzes q
WHERE u.email = 'aditi@student.com'
  AND q.title = 'Java Basics Quiz'
  AND b.name IN ('Bronze Achiever', 'Silver Scholar', 'Gold Master', 'Perfect Score');
