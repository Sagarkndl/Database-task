-- task 1

SELECT
    Assignment.id AS assignment_id,
    Task.name     AS task_name,
    Course.name   AS course_name
FROM Assignment
JOIN Task   ON Assignment.id_task   = Task.id
JOIN Course ON Assignment.id_course = Course.id;

-- task 2
SELECT
    Completion.id  AS completion_id,
    Completion.time,
    Assignment.id  AS assignment_id,
    Task.name      AS task_name
FROM Completion
JOIN Assignment ON Completion.id_assignment = Assignment.id
JOIN Task       ON Assignment.id_task       = Task.id;
 
--  task 3
SELECT
    Student.name  AS student_name,
    Course.name   AS course_name,
    Credits.grade,
    Credits.credits
FROM Credits
JOIN Student ON Credits.id_student = Student.id
JOIN Course  ON Credits.id_course  = Course.id;

-- task 4
SELECT
    Student.name AS student_name,
    Task.name    AS task_name,
    Completion.time
FROM Completion
JOIN Student    ON Completion.id_student    = Student.id
JOIN Assignment ON Completion.id_assignment = Assignment.id
JOIN Task       ON Assignment.id_task      = Task.id;

-- task 5
SELECT
    Course.name AS course_name,
    COUNT(Assignment.id) AS assignment_count
FROM Course
LEFT JOIN Assignment ON Assignment.id_course = Course.id
GROUP BY Course.id, Course.name;

-- task 6
SELECT
    Course.name,
    Course.description
FROM Course
LEFT JOIN Assignment ON Assignment.id_course = Course.id
WHERE Assignment.id IS NULL;
 
-- task 7
SELECT
    Assignment.id AS assignment_id,
    Task.name     AS task_name,
    Completion.time
FROM Completion
JOIN Assignment ON Completion.id_assignment = Assignment.id
JOIN Task       ON Assignment.id_task       = Task.id
WHERE Completion.time > '2025-01-01';

-- task 8

SELECT
    Student.name,
    Student.major
FROM Student
WHERE Student.id NOT IN (
    SELECT id_student FROM Credits
);

-- task 9

SELECT
    Course.name                        AS course_name,
    COUNT(DISTINCT Credits.id_student) AS total_students,
    AVG(Credits.grade)                 AS average_grade,
    SUM(Credits.credits)               AS total_credits
FROM Course
LEFT JOIN Credits ON Credits.id_course = Course.id
GROUP BY Course.id, Course.name;
