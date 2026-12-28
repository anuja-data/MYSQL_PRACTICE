// Select database
use CollegeDB

// Insert students
db.Students.insertMany([
  { StudRollNo: 1, StudName: "Anjali", grade: "A", hobbies: ["Cycling", "Reading"], fees: 25000 },
  { StudRollNo: 2, StudName: "Smith", grade: "B", hobbies: ["Gaming", "Music"], fees: 25000 },
  { StudRollNo: 3, StudName: "Kiran", grade: "B", hobbies: ["Cricket", "Cycling"], fees: 22000 },
  { StudRollNo: 4, StudName: "Rohan", grade: "C", hobbies: ["Swimming"], fees: 20000 },
  { StudRollNo: 5, StudName: "Aditi", grade: "A", hobbies: ["Cycling", "Painting"], fees: 25000 },
  { StudRollNo: 6, StudName: "Neha", grade: "B", hobbies: ["Dancing", "Reading"], fees: 23000 },
  { StudRollNo: 7, StudName: "Vikram", grade: "C", hobbies: ["Football", "Cycling"], fees: 21000 }
])

// Name starts with A and ends with I
db.Students.find({ StudName: { $regex: "^A.*I$", $options: "i" } })

// Update Smith's grade
db.Students.updateOne({ StudName: "Smith" }, { $set: { grade: "A" } })

// Increment Kiran's roll no
db.Students.updateOne({ StudName: "Kiran" }, { $inc: { StudRollNo: 1 } })

// Delete roll no 4
db.Students.deleteOne({ StudRollNo: 4 })

// Count grade B
db.Students.countDocuments({ grade: "B" })

// Sort by roll no ascending
db.Students.find().sort({ StudRollNo: 1 })

// Pagination (skip 3, limit 2)
db.Students.find().skip(3).limit(2)

// Grade A and Cycling hobby
db.Students.find({ grade: "A", hobbies: "Cycling" })

// $in and $nin on hobbies
db.Students.find({ hobbies: { $in: ["Reading", "Gaming"] } })
db.Students.find({ hobbies: { $nin: ["Cycling", "Cricket"] } })

// Total count
db.Students.countDocuments()

// Group by grade
db.Students.aggregate([
  { $group: { _id: "$grade", totalStudents: { $sum: 1 }, studentsList: { $push: "$StudName" } } }
])

// Roll no > 5
db.Students.find({ StudRollNo: { $gt: 5 } })

// Grade A or C
db.Students.find({ grade: { $in: ["A", "C"] } })

// Roll no 3 to 7
db.Students.find({ StudRollNo: { $gte: 3, $lte: 7 } })

// Remove fees field
db.Students.updateMany({ StudRollNo: { $in: [2, 3] } }, { $unset: { fees: "" } })

// Drop collection & database
db.Students.drop()
db.dropDatabase()
