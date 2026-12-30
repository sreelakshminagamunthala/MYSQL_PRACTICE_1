USE SVPCET;

INSERT INTO Department
 VALUES
 (10,'Computer Science'),
 (20,'Information Science'),
(30,'Electronics');

 INSERT INTO Student VALUES
 (101, 'Rahul', 21, 'rahul@gmail.com', 10),
 (102, 'Priya', 22, 'priya@gmail.com', 20),
 (103, 'Kiran', 20, 'kiran@gmail.com', 10),
(104, 'Sneha', 21, 'sneha@gmail.com', 30);

 INSERT INTO Course
 VALUES
 (1,'Java',5000),
 (2,'Python',4500),
 (3,'SQL',3000);

 INSERT INTO Enrollment
 (enrollment_id, student_id, course_id)
  VALUES
  (1, 101, 1),
  (2, 101, 3),
  (3, 102, 2),
  (4, 103, 1);

  SELECT*FROM Student;

  SELECT
  s.student_name,
 d.dept_name
  FROM Student s
  JOIN Department d
  ON s.dept_id=d.dept_id;

 SELECT
    s.student_name,
      c.course_name
  FROM Enrollment e
  JOIN Student s
  ON e.student_id = s.student_id
  JOIN Course c
  ON e.course_id = c.course_id
  WHERE c.course_name = 'Java';

 SELECT
     d.dept_name,
     COUNT(s.student_id) AS total_students
 FROM Department d
 LEFT JOIN Student s
 ON d.dept_id = s.dept_id
 GROUP BY d.dept_id, d.dept_name;

 SELECT
     s.student_name,
     SUM(c.fee) AS total_fee
 FROM Student s
 JOIN Enrollment e
  ON s.student_id = e.student_id
  JOIN Course c
 ON e.course_id = c.course_id
  GROUP BY s.student_id, s.student_name;






/*RIGHT JOIN*/


SELECT
e.emp_name,
d.dept_name
FROM Employee e
RIGHT JOIN Department d
ON e.dept_id=d.dept_id;


/*UNION*/

SELECT
 e.emp_name,
 d.dept_name
 FROM Employee e
 LEFT JOIN Department d
ON e.dept_id=d.dept_id

UNION

SELECT
e.emp_name,
d.dept_name
FROM Employee e
RIGHT JOIN Department d
ON e.dept_id=d.dept_id;




/*AVERAGE*/


SELECT
emp_name,salary
FROM Employee
WHERE salary>(
SELECT AVG(salary)
FROM Employee
);




SELECT
emp_name,dept_id
FROM Employee
WHERE dept_id IN (
SELECT dept_id
FROM Department
WHERE dept_name IN('IT','HR')
);



SELECT emp_name
FROM Employee
WHERE dept_id IN (
SELECT dept_id
FROM Department
WHERE location IN ('Banglore','Hyderabad')
);




SELECT emp_name,salary,dept_id
FROM Employee
WHERE salary> ANY(
SELECT salary
FROM Employee 
WHERE dept_id=2
);




SELECT dept_name
FROM Department d
WHERE EXISTS(
SELECT *
FROM Employee e
WHERE e.dept_id=d.dept_id
);

SELECT
e.emp_name,
e.salary,
e.dept_id
FROM Employee e
WHERE e.salary>(
SELECT AVG(e2.salary)
FROM Employee e2
WHERE e2.dept_id=e.dept_id
);

SELECT *
FROM(
SELECT
dept_id,
AVG(salary) AS avg_salary
FROM Employee
GROUP BY dept_id
)AS DepartmentSalary
WHERE avg_salary>60000;

SELECT
emp_name,
salary,
(SELECT AVG(salary)FROM Employee)AS company_avg_salary
FROM Employee;