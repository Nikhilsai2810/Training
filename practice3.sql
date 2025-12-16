use training1;
create table persons (
personid INT PRIMARY KEY,
lastname varchar(255),
firstname varchar(255),
age int NOT NULL
);

select * from persons;

create table orders (
orderid int NOT NULL,
personid int,
ordernum varchar(255) NOT NULL,
PRIMARY KEY(orderid),
FOREIGN KEY(personid) REFERENCES persons(personid)
);

select * from orders; 

INSERT INTO orders (orderid, personid, ordernum)
VALUES ('1','101','#12abc456');

INSERT INTO persons (personid, lastname, firstname, age)
VALUES (101, 'Doe', 'John', 30);

select * from persons;
select * from orders;

INSERT INTO persons (personid, lastname, firstname, age)
VALUES (101, 'Doe', 'John', 30);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE student (
    student_id INT PRIMARY KEY,                 -- Entity Integrity

    name VARCHAR(50) NOT NULL,                   -- Domain Integrity

    age INT CHECK (age >= 18),                   -- Domain + User-defined Integrity

    email VARCHAR(100) UNIQUE,                   -- Entity Integrity (UNIQUE key)

    gender CHAR(1) CHECK (gender IN ('M','F')),  -- Domain Integrity

    dept_id INT,                                 -- Referential Integrity

    admission_date DATE DEFAULT (CURRENT_DATE),    -- Domain Integrity

    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments VALUES (1, 'Computer Science');

INSERT INTO student
(student_id, name, age, email, gender, dept_id)
VALUES
(101, 'Rahul', 20, 'rahul@gmail.com', 'M', 1);

INSERT INTO student VALUES (NULL, 'Amit', 19, 'a@gmail.com', 'M', 1, CURRENT_DATE);

ALTER table persons ADD phnnumber VARCHAR(10);
select * from persons;

