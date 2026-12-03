
-- ===== SETUP =====

DROP TABLE IF EXISTS students;

CREATE TABLE students (
    person_id INTEGER PRIMARY KEY,
    age INTEGER,
    gender TEXT,
    nationality TEXT,
    first_generation INTEGER,
    disability_status INTEGER,
    family_income_level TEXT,
    scholarship_holder INTEGER,
    tuition_up_to_date INTEGER,
    part_time_job INTEGER,
    weekly_work_hours INTEGER,
    course_type TEXT,
    study_mode TEXT,
    semester INTEGER,
    international_student INTEGER,
    admission_grade REAL,
    previous_qualification_grade REAL,
    units_enrolled INTEGER,
    units_passed INTEGER,
    units_failed INTEGER,
    gpa_semester_1 REAL,
    gpa_semester_2 REAL,
    attendance_rate REAL,
    assignments_submitted_rate REAL,
    library_visits_per_month INTEGER,
    lms_logins_per_week REAL,
    extracurricular_activities INTEGER,
    missed_deadlines INTEGER,
    stress_level INTEGER,
    mental_health_support INTEGER,
    satisfaction_score INTEGER,
    commute_time_mins INTEGER,
    sleep_hours REAL,
    dropout INTEGER
);

-- ===== CHECKING THE COLUMNS =====

PRAGMA table_info(students);



-- ===== INSERTING STUDENT DATA =====

INSERT INTO students VALUES
(1,23,'Male','Brazil',0,0,'Low',1,0,1,24,'STEM','Online',7,0,164.6,165.1,11,11,0,3.44,2.55,77.3,75.0,4,16.3,0,3,8,0,6,37,5.7,0);

INSERT INTO students VALUES
(2,18,'Other','USA',1,1,'High',1,1,0,0,'Arts & Humanities','Full-time',6,1,175.2,164.1,14,11,3,2.56,2.53,52.1,80.1,3,8.4,1,1,7,0,6,15,5.4,1);

INSERT INTO students VALUES
(3,24,'Other','USA',0,0,'High',0,1,1,16,'Arts & Humanities','Full-time',3,0,126.0,179.3,17,14,3,3.43,2.73,100.0,67.8,3,11.3,1,0,2,0,3,4,4.3,0);

INSERT INTO students VALUES
(4,25,'Female','USA',0,1,'Middle',1,1,0,0,'Business','Full-time',1,0,75.5,161.9,13,11,2,2.51,2.10,83.9,100.0,2,13.2,1,1,5,0,7,10,6.7,0);

INSERT INTO students VALUES
(5,15,'Female','Canada',0,0,'Low',1,1,0,0,'Health Sciences','Part-time',2,0,89.0,101.8,8,7,1,3.93,2.88,61.6,100.0,4,7.4,1,0,7,0,10,24,5.8,0);

INSERT INTO students VALUES
(6,17,'Female','Indonesia',1,1,'Middle',1,1,0,0,'Law & Social Sciences','Part-time',7,0,170.2,125.3,8,6,2,1.94,1.39,87.6,96.4,0,0.0,1,2,4,1,10,8,7.5,0);

INSERT INTO students VALUES
(7,22,'Female','USA',1,0,'High',0,0,0,0,'Arts & Humanities','Full-time',6,0,117.0,163.5,16,13,3,2.54,2.29,74.3,80.9,1,14.9,1,2,5,1,5,25,6.0,0);

INSERT INTO students VALUES
(8,20,'Female','Philippines',0,0,'Middle',1,1,0,0,'Health Sciences','Full-time',3,0,97.3,159.3,9,8,1,3.44,2.23,92.8,99.6,3,6.9,0,1,7,0,10,36,6.4,0);

INSERT INTO students VALUES
(9,21,'Male','USA',0,0,'Middle',0,1,0,0,'STEM','Full-time',1,1,133.0,181.6,16,12,4,2.60,1.13,89.5,89.2,14,7.6,0,4,5,0,9,15,6.8,0);

INSERT INTO students VALUES
(10,19,'Male','Egypt',0,0,'Middle',0,1,0,0,'Arts & Humanities','Full-time',2,0,167.9,123.2,16,16,0,4.00,3.18,55.9,50.9,4,8.8,1,0,9,0,4,19,4.8,0);

-- ===== CHECKING RECORDS =====

SELECT COUNT(*) AS students_loaded
FROM students;

--TOPIC 1 – SELECT, DISTINCT AND ALIASES--

SELECT * FROM students;

SELECT person_id, age, gender, gpa_semester_2
FROM students;

SELECT DISTINCT course_type
FROM students;

SELECT DISTINCT
    gender,
    study_mode
FROM students;

SELECT
    person_id AS "STUDENT ID",
    gpa_semester_2 AS "SEMESTER 2 GPA"
FROM students;

--TOPIC 2 – WHERE, AND, OR AND NOT--


SELECT person_id, course_type
FROM students
WHERE course_type = 'STEM';

SELECT person_id, course_type
FROM students
WHERE course_type != 'STEM';

SELECT person_id, gpa_semester_2
FROM students
WHERE gpa_semester_2 >= 3;

SELECT person_id, attendance_rate, gpa_semester_2
FROM students
WHERE attendance_rate > 75
AND gpa_semester_2 > 2.5;

SELECT person_id, scholarship_holder, part_time_job
FROM students
WHERE scholarship_holder = 1
OR part_time_job = 1;

SELECT *
FROM students
WHERE NOT scholarship_holder = 1
AND gpa_semester_2 < 2;

--TOPIC-3 – BETWEEN, IN AND NOT IN--
--Q1. Show students whose Semester 2 GPA is between 2 and 3.5.--
SELECT person_id, gpa_semester_2
FROM students
WHERE gpa_semester_2 BETWEEN 2 AND 3.5;

--Q2. Show students from STEM, Business or Health Sciences courses.--

SELECT person_id, course_type
FROM students
WHERE course_type IN (
    'STEM',
    'Business',
    'Health Sciences'
);

--Q3. Show students who are not enrolled in STEM or Business courses.--

SELECT person_id, course_type
FROM students
WHERE course_type NOT IN (
    'STEM',
    'Business'
);

--Q4. Show students whose attendance is between 60% and 90%--

SELECT person_id, attendance_rate
FROM students
WHERE attendance_rate BETWEEN 60 AND 90;

--Q5. Show students whose family income is not Low or Middle.--

SELECT person_id, family_income_level
FROM students
WHERE family_income_level NOT IN ('Low', 'Middle');


-- Total student records

SELECT COUNT(*) AS Total_Students
FROM students;

-- Display all records

SELECT * FROM students;

-- Display first 10 records

SELECT * FROM students
LIMIT 10;

-- Average Semester 2 GPA

SELECT ROUND(AVG(gpa_semester_2), 2) AS Average_GPA
FROM students;



-- FINAL CHECK: TOTAL NUMBER OF STUDENTS --

SELECT COUNT(*) AS Total_Students
FROM students;


-- Display all student records --

SELECT *
FROM students;















