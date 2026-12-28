// Select database
use LibraryDB

// Insert books
db.Books.insertMany([
  { BookId: 1, Title: "Atomic Habits", Category: "SelfHelp", tags: ["Motivation", "Reading"], price: 450 },
  { BookId: 2, Title: "Clean Code", Category: "Coding", tags: ["Programming", "Java"], price: 650 },
  { BookId: 3, Title: "Python Crash", Category: "Coding", tags: ["Python", "Beginner"], price: 500 },
  { BookId: 4, Title: "Deep Work", Category: "SelfHelp", tags: ["Focus"], price: 400 },
  { BookId: 5, Title: "Algo Guide", Category: "Coding", tags: ["DSA", "Reading"], price: 700 },
  { BookId: 6, Title: "Rich Dad", Category: "Finance", tags: ["Money", "Business"], price: 350 },
  { BookId: 7, Title: "Data Science", Category: "Coding", tags: ["Python", "AI"], price: 800 }
])

// Title starts with A and ends with S
db.Books.find({ Title: { $regex: "^A.*S$", $options: "i" } })

// Update Clean Code's category
db.Books.updateOne({ Title: "Clean Code" }, { $set: { Category: "Tech" } })

// Increment Python Crash's BookId
db.Books.updateOne({ Title: "Python Crash" }, { $inc: { BookId: 1 } })

// Delete BookId 4
db.Books.deleteOne({ BookId: 4 })

// Count Coding books
db.Books.countDocuments({ Category: "Coding" })

// Sort by BookId ascending
db.Books.find().sort({ BookId: 1 })

// Pagination (skip 3, limit 2)
db.Books.find().skip(3).limit(2)

// Category Coding and Python tag
db.Books.find({ Category: "Coding", tags: "Python" })

// $in and $nin on tags
db.Books.find({ tags: { $in: ["Reading", "Java"] } })
db.Books.find({ tags: { $nin: ["Python", "Focus"] } })

// Total count
db.Books.countDocuments()

// Group by category
db.Books.aggregate([
  { $group: { _id: "$Category", totalBooks: { $sum: 1 }, bookTitles: { $push: "$Title" } } }
])

// BookId > 5
db.Books.find({ BookId: { $gt: 5 } })

// Category SelfHelp or Finance
db.Books.find({ Category: { $in: ["SelfHelp", "Finance"] } })

// BookId 3 to 7
db.Books.find({ BookId: { $gte: 3, $lte: 7 } })

// Remove price field
db.Books.updateMany({ BookId: { $in: [2, 3] } }, { $unset: { price: "" } })

// Drop collection & database
db.Books.drop()
db.dropDatabase()
