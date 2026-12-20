// Update age
MATCH (s:Student {name: "Anuja"})
SET s.age = 21
RETURN s;

// Add new property
MATCH (s:Student {name: "Anuja"})
SET s.course = "MCA"
RETURN s;

// Update multiple properties
MATCH (s:Student {name: "Anuja"})
SET s.age = 21,
    s.city = "Pune"
RETURN s;

// Add label
MATCH (s:Student {name: "Anuja"})
SET s:CollegeStudent
RETURN s;

// Update multiple properties using SET
MATCH (s:Student {name: "Anuja"})
SET s += {age: 22, city: "Nanded"}
RETURN s;