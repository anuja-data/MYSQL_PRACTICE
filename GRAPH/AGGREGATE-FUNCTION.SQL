// Count students
MATCH (s:Student)
RETURN COUNT(s);

// Sum of ages
MATCH (s:Student)
RETURN SUM(s.age);

// Average age
MATCH (s:Student)
RETURN AVG(s.age);

// Maximum age
MATCH (s:Student)
RETURN MAX(s.age);

// Minimum age
MATCH (s:Student)
RETURN MIN(s.age);

// Collect names
MATCH (s:Student)
RETURN COLLECT(s.name);

// Count unique cities
MATCH (s:Student)
RETURN COUNT(DISTINCT s.city);