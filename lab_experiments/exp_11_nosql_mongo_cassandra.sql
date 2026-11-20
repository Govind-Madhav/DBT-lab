-- Experiment 11: NoSQL Exercises

-- 11a. MongoDB (Run these in `mongosh`)
/*
use lab_db

// CRUD Operations
db.students.insertOne({
    student_id: 101,
    name: "Govind",
    course: "Computer Science",
    skills: ["SQL", "Python"]
})

db.students.find({ course: "Computer Science" })

db.students.updateOne(
    { student_id: 101 },
    { $set: { course: "Data Science" } }
)

// Indexing
db.students.createIndex({ student_id: 1 })
*/

-- 11b. Cassandra (Run these in `cqlsh`)
/*
CREATE KEYSPACE IF NOT EXISTS lab_keyspace 
WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

USE lab_keyspace;

CREATE TABLE IF NOT EXISTS students (
    student_id int PRIMARY KEY,
    first_name text,
    last_name text,
    course text
);

INSERT INTO students (student_id, first_name, last_name, course) 
VALUES (1, 'Ayush', 'Kumar', 'IT');

SELECT * FROM students WHERE student_id = 1;
*/
