// Find student by name
MATCH (s:Student)
WHERE s.name = "Anuja"
RETURN s;

// Age greater than 20
MATCH (s:Student)
WHERE s.age > 20
RETURN s;

// Age less than 20
MATCH (s:Student)
WHERE s.age < 20
RETURN s;

// Age greater than or equal to 20
MATCH (s:Student)
WHERE s.age >= 20
RETURN s;

// Age not equal to 20
MATCH (s:Student)
WHERE s.age <> 20
RETURN s;

// AND condition
MATCH (s:Student)
WHERE s.age > 18 AND s.city = "Pune"
RETURN s;

// OR condition
MATCH (s:Student)
WHERE s.city = "Pune" OR s.city = "Nanded"
RETURN s;

// IN condition
MATCH (s:Student)
WHERE s.city IN ["Pune", "Nanded"]
RETURN s;

// NOT condition
MATCH (s:Student)
WHERE NOT s.city = "Pune"
RETURN s;

// Check property exists
MATCH (s:Student)
WHERE s.city IS NOT NULL
RETURN s;

// Check property is missing
MATCH (s:Student)
WHERE s.city IS NULL
RETURN s;