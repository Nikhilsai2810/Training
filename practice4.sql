use training1;
create table student (
studentid int PRIMARY KEY,
studentname varchar(250) NOT NULL,
email varchar(50),
age int 
);
ALTER table student ADD phnnumber VARCHAR(15);
INSERT INTO student (studentid,studentname,email,age,phnnumber)
VALUES (1,'Nikhil','nikhil@gmail.com',23,'86868686');

INSERT INTO student (studentid, studentname, email, age, phnnumber)
VALUES (2, 'Priya Sharma', 'priya.s@example.com', 21, '9876543210');

INSERT INTO student (studentid, studentname, email, age, phnnumber)
VALUES (3, 'Rohit Verma', 'rohit.v@univ.edu', 24, '7775553331');

INSERT INTO student (studentid, studentname, email, age, phnnumber)
VALUES (4, 'Anjali Singh', 'anjali.singh@mail.com', 22, '6655443322');

INSERT INTO student (studentid, studentname, email, age, phnnumber)
VALUES (5, 'Karan Mehta', 'karanm@test.org', 25, '9988776655');

INSERT INTO student (studentid, studentname, email, age, phnnumber)
VALUES (6, 'Sneha Reddy', 'sneha.r@online.co', 20, '8765432109');

INSERT INTO student (studentid, studentname, email, age, phnnumber)
VALUES (7, 'Vijay Kumar', 'vijayk@school.in', 23, '7788990011');

INSERT INTO student (studentid, studentname, email, age, phnnumber)
VALUES (8, 'Shweta Joshi', 'shweta.j@data.com', 21, '6543210987');

INSERT INTO student (studentid, studentname, email, age, phnnumber)
VALUES (9, 'Arjun Das', 'arjund@dbms.org', 24, '9001122334');

INSERT INTO student (studentid, studentname, email, age, phnnumber)
VALUES (10, 'Neha Gupta', 'neha.gupta@mail.net', 22, '8899776655');

select * from student;

UPDATE student
set studentname = 'NIHKIL SAI'
where studentid = 1 ;

TRUNCATE table student;

DROP table student;

select * from student;

DELETE from student 
WHERE studentid = 5;

select studentname from student;

select studentname from student where studentid = 1;
select studentname from student where studentid in (1,6);
select studentname from student where studentid between 1 and 6;

select * from student 
LIMIT 1;