create DATABASE studentrepo;
use studentrepo;

CREATE TABLE Student (
    id INT PRIMARY KEY NOT NULL, 
    name VARCHAR(100) NOT NULL, 
    class VARCHAR(50) NOT NULL, 
    mark INT,
    gender VARCHAR(10)
);

ALTER TABLE student RENAME COLUMN mark TO marks;
INSERT INTO Student (id, name, class, marks, gender)
VALUES
(1, 'John Deo', 'Four', 75, 'female'),
(2, 'Max Ruin', 'Three', 85, 'male'),
(3, 'Arnold', 'Three', 55, 'male'),
(4, 'Krish Star', 'Four', 60, 'female'),
(5, 'John Mike', 'Four', 60, 'female'),
(6, 'Alex John', 'Four', 55, 'male'),
(7, 'My John Rob', 'Five', 78, 'male'),
(8, 'Asruid', 'Five', 85, 'male'),
(9, 'Tes Qry', 'Six', 78, 'male'), -- Note: The image says 'male' for Tes Qry.
(10, 'Big John', 'Four', 55, 'female');

select * from Student;

SET SQL_SAFE_UPDATES = 0;

UPDATE Student
set marks = 70
WHERE name = 'Arnold';

select * from Student;

DELETE FROM  Student
WHERE name = 'TES QRY' ;

select * from Student;

select * from Student
ORDER BY marks ASC;

select * from Student
ORDER BY marks DESC;

SELECT COUNT(*)
FROM Student
WHERE gender = 'female';

select * from Student
where marks = (select min(marks) from Student);

select * from Student
where marks = (select max(marks) from Student);





