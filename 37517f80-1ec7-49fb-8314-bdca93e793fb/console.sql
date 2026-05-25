CREATE DATABASE "UniversityDB";
CREATE SCHEMA university;
CREATE TABLE university.Students (
                                     student_id SERIAL PRIMARY KEY,
                                     first_name VARCHAR(50) NOT NULL,
                                     last_name VARCHAR(50) NOT NULL,
                                     birth_date DATE,
                                     email VARCHAR(255) NOT NULL UNIQUE
);
CREATE TABLE university.Courses (
                                    course_id SERIAL PRIMARY KEY,
                                    course_name VARCHAR(100) NOT NULL,
                                    credits INT
);
CREATE TABLE university.Enrollments (
                                        enrollment_id SERIAL PRIMARY KEY,
    -- Khóa ngoại tham chiếu đến bảng Students
                                        student_id INT REFERENCES university.Students(student_id),

    -- Khóa ngoại tham chiếu đến bảng Courses
                                        course_id INT REFERENCES university.Courses(course_id),

                                        enroll_date DATE DEFAULT CURRENT_DATE
);
-- DROP TABLE university.Enrollments;
-- DROP TABLE university.Students;
 DROP TABLE university.Courses;