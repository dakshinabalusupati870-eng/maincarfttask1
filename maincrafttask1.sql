create database StudentManagement;
use StudentManagement;

-- creating students table
create table Students (
  StudentID int auto_increment primary key,
  Name varchar(50),
  Gender varchar(10),
  Age int,
  Grade varchar(5),
  MathScore int,
  ScienceScore int,
  EnglishScore int
);

-- inserting sample records with Indian names
insert into Students (Name, Gender, Age, Grade, MathScore, ScienceScore, EnglishScore) values
('Aarav', 'Male', 14, '8A', 85, 90, 78),
('Priya', 'Female', 15, '9B', 72, 68, 80),
('Rohit', 'Male', 14, '8A', 95, 88, 92),
('Sneha', 'Female', 16, '10A', 65, 70, 60),
('Arjun', 'Male', 15, '9A', 88, 75, 84),
('Kavya', 'Female', 14, '8B', 92, 95, 89),
('Vikram', 'Male', 16, '10B', 58, 62, 55),
('Meera', 'Female', 15, '9A', 78, 82, 85),
('Ishaan', 'Male', 14, '8B', 81, 79, 77),
('Ananya', 'Female', 16, '10A', 90, 87, 93);

-- =========================
-- Queries with explanations
-- =========================

-- 1. Show all students
select * from Students;
-- Explanation: Lists all 10 students with their details (ID, name, gender, age, grade, and scores).

-- 2. Average score in each subject
select avg(MathScore) as Avg_Math,
       avg(ScienceScore) as Avg_Science,
       avg(EnglishScore) as Avg_English
from Students;
-- Explanation: Shows the average marks for Math, Science and English across all students.

-- 3. Top performer (highest total score)
select Name, Grade, (MathScore + ScienceScore + EnglishScore) as TotalScore
from Students
order by TotalScore desc
limit 1;
-- Explanation: Finds the student with the highest combined marks. Expected: Rohit with 275.

-- 4. Count of students per grade
select Grade, count(*) as StudentCount
from Students
group by Grade;
-- Explanation: Displays how many students are in each grade (e.g., 8A has 2, 10A has 2, etc.).

-- 5. Average score by gender
select Gender,
       avg(MathScore) as Avg_Math,
       avg(ScienceScore) as Avg_Science,
       avg(EnglishScore) as Avg_English
from Students
group by Gender;
-- Explanation: Compares the average scores of male vs female students in each subject.

-- 6. Students with Math > 80
select * from Students
where MathScore > 80;
-- Explanation: Lists students who scored more than 80 in Math.
-- Expected: Aarav, Rohit, Arjun, Kavya, Ishaan, Ananya.

-- 7. Update a student’s grade (example: Aarav to 9A)
update Students
set Grade = '9A'
where Name = 'Aarav';
-- Explanation: Changes Aarav’s grade from 8A to 9A as an example of update query.
