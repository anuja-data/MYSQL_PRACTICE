// Remove age property
MATCH (s:Student {name: "Anuja"})
REMOVE s.age
RETURN s;

// Remove city property
MATCH (s:Student {name: "Anuja"})
REMOVE s.city
RETURN s;

// Remove label
MATCH (s:Student {name: "Anuja"})
REMOVE s:Student
RETURN s;