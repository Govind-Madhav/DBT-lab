use lab_db

// CRUD Operations
console.log("Inserting student...");
db.students.insertOne({
    student_id: 101,
    name: "Govind",
    course: "Computer Science",
    skills: ["SQL", "Python"]
})

console.log("Finding student in Computer Science...");
printjson(db.students.find({ course: "Computer Science" }).toArray())

console.log("Updating course to Data Science...");
db.students.updateOne(
    { student_id: 101 },
    { $set: { course: "Data Science" } }
)

// Indexing
console.log("Creating index on student_id...");
db.students.createIndex({ student_id: 1 })

console.log("Final check for student 101:");
printjson(db.students.findOne({ student_id: 101 }))
