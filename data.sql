-- INSERT SAMPLE STUDENTS
INSERT INTO Students (name, email) VALUES
('Arjun', 'arjun@gmail.com'),
('Meera', 'meera@gmail.com'),
('Rohit', 'rohit@gmail.com');

-- INSERT SAMPLE COURSES
INSERT INTO Courses (course_name, fees) VALUES
('Data Science', 12000),
('Web Development', 15000),
('Cloud Computing', 18000);

-- SAMPLE ENROLLMENTS
INSERT INTO Enrollment (student_id, course_id, enroll_date) VALUES
(1, 2, '2025-01-10'),
(2, 1, '2025-01-12'),
(3, 3, '2025-01-15');

-- SAMPLE PAYMENTS
INSERT INTO Payments (enroll_id, amount_paid, payment_date) VALUES
(1, 15000, '2025-01-11'),
(2, 12000, '2025-01-13');