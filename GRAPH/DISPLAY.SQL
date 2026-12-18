// Display all nodes
MATCH (n)
RETURN n;

// Display all students
MATCH (s:Student)
RETURN s;

// Display student names
MATCH (s:Student)
RETURN s.name;

// Display name and age
MATCH (s:Student)
RETURN s.name, s.age;

// Display all properties
MATCH (s:Student)
RETURN properties(s);

// Display labels
MATCH (n)
RETURN labels(n);