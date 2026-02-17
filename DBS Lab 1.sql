create table student_ahmed(
    Student_ID NUMBER,
    Student_Name VARCHAR2(100),
    Date_of_Birth DATE
);

create table courses_ahmed(
    course_id NUMBER PRIMARY KEY,
    course_name VARCHAR(50)
);

create table teachers_ahmed(
    teacher_id NUMBER PRIMARY KEY
);

create table department_ahmed(
    dept_id NUMBER,
    dept_name VARCHAR2(100)
);

ALTER TABLE student_ahmed
ADD email VARCHAR2(100);

ALTER TABLE student_ahmed
MODIFY Student_Name VARCHAR2(150);

ALTER TABLE teachers_ahmed
ADD phone_no NUMBER(10);

ALTER TABLE courses_ahmed
MODIFY course_name VARCHAR2(100);

ALTER TABLE student_ahmed
ADD PRIMARY KEY (Student_ID);

ALTER TABLE department_ahmed
ADD CONSTRAINT dept_pk PRIMARY KEY(dept_id);

create table enrollment_ahmed(
    enroll_id NUMBER Primary Key,
    student_id NUMBER,
    course_id NUMBER
);

ALTER TABLE enrollment_ahmed
ADD FOREIGN KEY (student_id)
REFERENCES student_ahmed(Student_ID);

ALTER TABLE enrollment_ahmed
ADD FOREIGN KEY (course_id)
REFERENCES courses_ahmed(course_id);

DESC student_ahmed;

DESC enrollment_ahmed;

ALTER TABLE student_ahmed
RENAME TO student_details;

ALTER TABLE courses_ahmed
RENAME COLUMN course_name TO cname;

ALTER TABLE teachers_ahmed
RENAME COLUMN phone_no TO mobile_no;

TRUNCATE TABLE enrollment_ahmed;











