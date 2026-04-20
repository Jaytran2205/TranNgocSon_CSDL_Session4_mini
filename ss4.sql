create database ss4;
use ss4;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    total_sessions INT CHECK (total_sessions > 0),
    instructor_id INT,

    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    enrollment_date DATE DEFAULT (CURRENT_DATE),

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    student_id INT,
    course_id INT,
    midterm_score DECIMAL(4,2) CHECK (midterm_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student VALUES
(1, 'Nguyen Van A', '2003-01-01', 'a@gmail.com'),
(2, 'Tran Thi B', '2003-02-02', 'b@gmail.com'),
(3, 'Le Van C', '2003-03-03', 'c@gmail.com'),
(4, 'Pham Thi D', '2003-04-04', 'd@gmail.com'),
(5, 'Hoang Van E', '2003-05-05', 'e@gmail.com');

INSERT INTO Instructor VALUES
(1, 'Teacher A', 't1@gmail.com'),
(2, 'Teacher B', 't2@gmail.com'),
(3, 'Teacher C', 't3@gmail.com'),
(4, 'Teacher D', 't4@gmail.com'),
(5, 'Teacher E', 't5@gmail.com');

INSERT INTO Course VALUES
(1, 'SQL Basic', 'Learn SQL', 10, 1),
(2, 'Java Core', 'Learn Java', 12, 2),
(3, 'Web Dev', 'HTML CSS JS', 15, 3),
(4, 'Python', 'Python Programming', 14, 4),
(5, 'Database', 'DB Design', 10, 5);

INSERT INTO Enrollment VALUES
(1,1,CURRENT_DATE),
(1,2,CURRENT_DATE),
(2,1,CURRENT_DATE),
(3,3,CURRENT_DATE),
(4,4,CURRENT_DATE);

INSERT INTO Result VALUES
(1,1,8.5,9.0),
(1,2,7.0,8.0),
(2,1,6.5,7.5),
(3,3,9.0,9.5),
(4,4,5.5,6.0);

UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

UPDATE Course
SET description = 'Advanced SQL Course'
WHERE course_id = 1;

UPDATE Result
SET final_score = 9.8
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment
WHERE student_id = 4 AND course_id = 4;

DELETE FROM Result
WHERE student_id = 4 AND course_id = 4;

SELECT * FROM Student;

SELECT * FROM Instructor;

SELECT * FROM Course;

SELECT * FROM Enrollment;

SELECT * FROM Result;