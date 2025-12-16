create DATABASE assignment2;
use assignment2;
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    age INT,
    marks INT
);
INSERT INTO students (student_id, name, department, age, marks)
VALUES (1,'Nikhil', 'CSE', 23, 81);

INSERT INTO students (student_id, name, department, age, marks)
VALUES
(2, 'Priya', 'ECE', 21, 75),
(3, 'Rohit', 'IT', 24, 68),
(4, 'Anjali', 'CSE', 22, 90),
(5, 'Sai', 'EEE', 22, 76),
(6, 'Pritham', 'ECE', 22, 97),
(7, 'Richi', 'IT', 24, 78),
(8, 'Anjan', 'CSE', 23, 90),
(9, 'Sasi', 'EEE', 24, 66);
select * from students;

INSERT INTO students (student_id, name, department, age)
VALUES (10, 'Karan', 'MECH', 25);

INSERT INTO students (student_id, name, department, age)
VALUES (11, 'Hemanth', 'ECE', 24);

INSERT INTO students (student_id, name, department, age)
VALUES (12, 'Shyam', 'CSE', 81);

select * from students;
select name, department from students;

select * from students where department = 'CSE' ;

select * from students where marks > 70 ;

select * from students where age between 18 and 22 ;

select * from students 
ORDER BY marks DESC;

select COUNT(student_id) as totalstudents
from students;

UPDATE students
set marks = 65 where student_id = 9;

UPDATE students
set marks = (marks+5) ;

UPDATE students set department = 'ECE' where student_id = 4;

UPDATE students
set marks = 0 where marks is NULL;

UPDATE students set age = 23 where department = 'ECE';

DELETE FROM students where student_id = 7;

DELETE FROM students where marks < 40;

DELETE FROM students where department = 'MECH';
 select * from students;
 
 DELETE FROM students;
 
 select * from students ;


SET SQL_SAFE_UPDATES = 1;