//  Create Students
CREATE
(P1:person {name:"Arun", age:20}),
(P2:person {name:"Bala", age:21});

//  Create Courses
CREATE
(C1:Course {name:"CSE"}),
(C2:Course {name:"IT"});

// Create Professor
CREATE
(PP:professor {name:"Dr.Smith"});

// Arun enrolled in CSE
MATCH (P:person {name:"Arun"}),
      (C:Course {name:"CSE"})
CREATE (P)-[:ENROLLED]->(C);

//  Bala enrolled in IT
MATCH (P:person {name:"Bala"}),
      (C:Course {name:"IT"})
CREATE (P)-[:ENROLLED]->(C);

//  Dr. Smith teaches CSE and IT
MATCH (PP:professor {name:"Dr.Smith"}),
      (C1:Course {name:"CSE"}),
      (C2:Course {name:"IT"})
CREATE
(PP)-[:TEACHES]->(C1),
(PP)-[:TEACHES]->(C2);


// Q1. Find all students and their enrolled courses
MATCH (P:person)-[:ENROLLED]->(C:Course)
RETURN P, C;


// Q2. Find courses taught by Dr. Smith
MATCH (PP:professor {name:"Dr.Smith"})-[:TEACHES]->(C:Course)
RETURN C;


// Q3. Find students enrolled in courses taught by Dr. Smith
MATCH (PP:professor {name:"Dr.Smith"})-[:TEACHES]->(C:Course)
MATCH (P:person)-[:ENROLLED]->(C)
RETURN P.name, C.name;


// Q4. Find which course Bala enrolled in
MATCH (P:person {name:"Bala"})-[:ENROLLED]->(C:Course)
RETURN C.name;


// Q5. Find all students enrolled in CSE
MATCH (P:person)-[:ENROLLED]->(C:Course {name:"CSE"})
RETURN P.name;


// Q6. Find all students enrolled in IT
MATCH (P:person)-[:ENROLLED]->(C:Course {name:"IT"})
RETURN P.name;


// Q7. Find professor teaching Arun's course
MATCH (P:person {name:"Arun"})-[:ENROLLED]->(C:Course)
MATCH (PP:professor)-[:TEACHES]->(C)
RETURN PP.name, C.name;


// Q8. Show complete system details
MATCH (P:person)-[R:ENROLLED]->(C:Course)
OPTIONAL MATCH (PP:professor)-[T:TEACHES]->(C)
RETURN P, R, C, PP, T;


// Q9. List all students
MATCH (P:person)
RETURN P.name, P.age;


// Q10. Drop Database
// Execute separately:
// :use system
// SHOW DATABASES;
// DROP DATABASE university;
