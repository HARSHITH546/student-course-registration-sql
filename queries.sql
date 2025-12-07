-- READ: List all students with course details
SELECT s.name, s.email, c.course_name, e.enroll_date
FROM Enrollment e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- CREATE: Register a student
INSERT INTO Enrollment (student_id, course_id, enroll_date)
VALUES (1, 1, CURDATE());

-- UPDATE: Change course for enrollment
UPDATE Enrollment
SET course_id = 3
WHERE enroll_id = 1;

-- DELETE: Remove an enrollment
DELETE FROM Enrollment
WHERE enroll_id = 3;

-------------------------------------------------
-- Stored Procedure: Register Student for a Course
-------------------------------------------------

DELIMITER $$

CREATE PROCEDURE RegisterStudent (
    IN stu_id INT,
    IN course INT
)
BEGIN
    INSERT INTO Enrollment (student_id, course_id, enroll_date)
    VALUES (stu_id, course, CURDATE());

    SELECT fees AS Course_Fee
    FROM Courses
    WHERE course_id = course;
END $$

DELIMITER ;

-------------------------------------------------
-- ANALYTICAL QUERIES
-------------------------------------------------

-- 1. Total students enrolled per course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM Courses c
LEFT JOIN Enrollment e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- 2. Students who enrolled but did not pay
SELECT s.name, c.course_name
FROM Enrollment e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
LEFT JOIN Payments p ON e.enroll_id = p.enroll_id
WHERE p.payment_id IS NULL;

-- 3. Total revenue collected
SELECT SUM(amount_paid) AS total_revenue
FROM Payments;