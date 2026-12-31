# Student Enrollment Database (SQL Joins)

A small SQL project that stores departments, students, courses and enrollments, and uses joins to combine data across tables.

## Database

`SVPCET`

## Tables

| Table | Data stored |
|---|---|
| Department | Department ID and name |
| Student | Student ID, name, age, email and department ID |
| Course | Course ID, name and fee |
| Enrollment | Enrollment ID, student ID and course ID |

## Relationships

- Each student belongs to a department.
- Enrollment links students to courses.
- A student can enroll in more than one course.

## Sample Data

- **Departments:** Computer Science, Information Science, Electronics
- **Students:** Rahul, Priya, Kiran, Sneha
- **Courses:** Java (5000), Python (4500), SQL (3000)
- **Enrollments:** 4 records

## Queries

1. Display all students.
2. Join `Student` and `Department` to show each student's name with their department name.

## Concepts Used

- `INSERT INTO` with multiple rows
- `SELECT`
- Table aliases
- Joins
- `UNION` to combine the results of two queries
- `AVG()` to calculate an average
- `EXISTS` to check whether a subquery returns any rows
- `ANY` to compare a value with the results of a subquery

## How to Run

1. Create the `SVPCET` database and its four tables.
2. Run the `INSERT` statements.
3. Run the `SELECT`, join, `UNION`, `AVG`, `EXISTS` and `ANY` queries.
