// 1. Create Database
use College

// 2. Create Collection
db.createCollection("Students")

// 3. Insert Multiple Documents
db.Students.insertMany([
    {StudRollNo: 1, StudName: "Smith", Grade: "A", Hobbies: "Cycling", Fees: 25000},
    {StudRollNo: 2, StudName: "Kiran", Grade: "C", Hobbies: "Cricket", Fees: 25000},
    {StudRollNo: 3, StudName: "Akshay", Grade: "B", Hobbies: "Cycling", Fees: 50000},
    {StudRollNo: 4, StudName: "Akshara", Grade: "B", Hobbies: "Swimming", Fees: 45000},
    {StudRollNo: 5, StudName: "Mayur", Grade: "C", Hobbies: "Dancing", Fees: 95000},
    {StudRollNo: 6, StudName: "Ayush", Grade: "A", Hobbies: "Reading", Fees: 58000},
    {StudRollNo: 7, StudName: "Aditi", Grade: "D", Hobbies: "Singing", Fees: 25000}
])

// 4. Display All Documents
db.Students.find()

// 5. Find Names Starting With A
db.Students.find({StudName: {$regex: "^A"}})

// 6. Find Names Ending With i
db.Students.find({StudName: {$regex: "i$"}})

// 7. Update Student Grade
db.Students.updateOne(
    {StudName: "Akshara"},
    {$set: {Grade: "A"}}
)

// 8. Increment Roll Number By 1
db.Students.updateOne(
    {StudName: "Kiran"},
    {$inc: {StudRollNo: 1}}
)

// 9. Delete Student By Roll Number
db.Students.deleteOne({StudRollNo: 7})

// 10. Count Students Having Grade B
db.Students.countDocuments({Grade: "B"})

// 11. Sort By Roll Number Ascending
db.Students.find().sort({StudRollNo: 1})

// 12. Skip First 3 And Display 2 Documents
db.Students.find().skip(3).limit(2)

// 13. Find Grade A And Hobbies Cycling
db.Students.find({
    Grade: "A",
    Hobbies: "Cycling"
})

// 14. Using $in
db.Students.find({
    Grade: {$in: ["A", "C"]}
})

// 15. Using $nin
db.Students.find({
    Grade: {$nin: ["A", "C"]}
})

// 16. Count Total Documents
db.Students.countDocuments()

// 17. Group Students By Grade
db.Students.aggregate([
    {
        $group: {
            _id: "$Grade",
            TotalStudents: {$sum: 1}
        }
    }
])

// 18. Find Roll Number Greater Than 5
db.Students.find({
    StudRollNo: {$gt: 5}
})

// 19. Find Grade A Or C
db.Students.find({
    Grade: {$in: ["A", "C"]}
})

// 20. Find Roll Number Between 3 And 7
db.Students.find({
    StudRollNo: {$gte: 3, $lte: 7}
})

// 21. Remove Fees Field From Roll Number 2 And 3
db.Students.updateMany(
    {StudRollNo: {$in: [2, 3]}},
    {$unset: {Fees: ""}}
)

// 22. Drop Collection
db.Students.drop()

// 23. Drop Database
db.dropDatabase()