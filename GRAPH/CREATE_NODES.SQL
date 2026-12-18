// Create empty node
CREATE (s:Student);

// Create node with properties
CREATE (s:Student {
    name: "Anuja",
    age: 20,
    city: "Pune"
});

// Create multiple nodes
CREATE
(s1:Student {name: "Anuja", age: 20}),
(s2:Student {name: "Priya", age: 21}),
(s3:Student {name: "Rahul", age: 22});

// Create teacher
CREATE (t:Teacher {name: "Sneha"});

// Create college
CREATE (c:College {name: "IMCC"});

// Create course
CREATE (c:Course {name: "Python"});