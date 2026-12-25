// Task 1: Switch to TechCorp database, create collections, and list them
use TechCorp
db.createCollection("Department")
db.createCollection("Employee")
show collections

// Task 2: Insert multiple documents into Department
db.Department.insertMany([
  { DeptId: 101, DeptName: "IT", Manager: "Alice" },
  { DeptId: 102, DeptName: "Finance", Manager: "Bob" },
  { DeptId: 103, DeptName: "MCA", Manager: "Charlie" }
])

// Task 3: Insert single and multiple documents into Employee
db.Employee.insertOne({ ID: 1, Name: "Arav", department: "IT", Salary: 25000 })
db.Employee.insertMany([
  { ID: 2, Name: "Riya", department: "MCA", Salary: 35000 },
  { ID: 3, Name: "Ravi", department: "IT", Salary: 30000 },
  { ID: 4, Name: "Mangesh", department: "MBA", Salary: 25000 },
  { ID: 5, Name: "Anvi", department: "Finance", Salary: 50000 }
])

// Task 4: Fetch one and all documents in the IT department
db.Employee.findOne({ department: "IT" })
db.Employee.find({ department: "IT" })

// Task 5: Project only Name and Salary while hiding _id
db.Employee.find({}, { Name: 1, Salary: 1, _id: 0 })

// Task 6: Update Mangesh's department to MCA
db.Employee.updateOne({ Name: "Mangesh" }, { $set: { department: "MCA" } })

// Task 7: Add nested idCards object to Mangesh and query using dot notation
db.Employee.updateOne({ Name: "Mangesh" }, { $set: { idCards: { hasPanCard: true, hasAdharCard: true } } })
db.Employee.find({ "idCards.hasPanCard": true })

// Task 8: Add Hobbies array, search, push items, and filter by array size > 2
db.Employee.updateMany({}, { $set: { Hobbies: ["Playing games", "Singing"] } })
db.Employee.find({ Hobbies: "Singing" })
db.Employee.find({ Hobbies: "Singing" }).count()
db.Employee.updateOne({ Name: "Arav" }, { $push: { Hobbies: "Basketball" } })
db.Employee.updateMany({ Name: { $in: ["Riya", "Anvi"] } }, { $push: { Hobbies: { $each: ["Reading", "Photography"] } } })
db.Employee.find({ $expr: { $gt: [{ $size: "$Hobbies" }, 2] } })

// Task 9: Increment Salary of all employees by 2000
db.Employee.updateMany({}, { $inc: { Salary: 2000 } })

// Task 10: Filter Salary > 30000 and department not equal to IT
db.Employee.find({ Salary: { $gt: 30000 } })
db.Employee.find({ department: { $ne: "IT" } })

// Task 11: Filter Name in list and department not in list
db.Employee.find({ Name: { $in: ["Ravi", "Anvi"] } })
db.Employee.find({ department: { $nin: ["IT", "MCA"] } })

// Task 12: Set DOJ dates and query employees who joined after Dec 1, 2024
db.Employee.updateOne({ Name: "Arav" }, { $set: { DOJ: new Date("2024-11-20") } })
db.Employee.updateMany({ Name: { $ne: "Arav" } }, { $set: { DOJ: new Date() } })
db.Employee.find({ DOJ: { $gt: new Date("2024-12-01") } })

// Task 13: Pattern search using $regex for starts with R and case-insensitive contains a
db.Employee.find({ Name: { $regex: /^R/ } })
db.Employee.find({ Name: { $regex: /a/, $options: "i" } })

// Task 14: Set Salary to null, find null Salary, and unset Hobbies field
db.Employee.updateMany({ ID: { $in: [3, 4] } }, { $set: { Salary: null } })
db.Employee.find({ Salary: null })
db.Employee.updateMany({}, { $unset: { Hobbies: "" } })

// Task 15: Sort, skip, limit, group count by department, and cross-collection lookup
db.Employee.find({}).sort({ Salary: -1 }).skip(1).limit(2)
db.Employee.aggregate([{ $group: { _id: "$department", count: { $sum: 1 } } }])
const itDept = db.Department.findOne({ DeptName: "IT" })
db.Employee.countDocuments({ department: itDept.DeptName })

// Task 16: Delete one document by Name and delete all remaining documents
db.Employee.deleteOne({ Name: "Ravi" })
db.Employee.deleteMany({})
