-- Updated students table with AUTO_INCREMENT for student_id
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    date_of_birth DATE,
    enrollment_date DATE,
    major VARCHAR(100)
);