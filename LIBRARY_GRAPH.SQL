// Q1. Find all books borrowed by Emma
MATCH (P:person {name:"Emma"})-[:BORROWED]->(B:book)
RETURN B;


// Q2. Find members who haven't borrowed any books
MATCH (P:person)
WHERE NOT (P)-[:BORROWED]->(:book)
RETURN P;


// Q3. Find books borrowed more than once
MATCH (P:person)-[r:BORROWED]->(B:book)
WITH B, COUNT(r) AS total_borrowed
WHERE total_borrowed > 1
RETURN B.name, total_borrowed;


// Q4. Find most recent borrower for each book
MATCH (P:person)-[r:BORROWED]->(B:book)
WITH B, P, r
ORDER BY r.borrow_date DESC
WITH B, COLLECT({
    member:P.name,
    borrow_date:r.borrow_date
})[0] AS latest
RETURN B.name AS Book,
       latest.member AS Borrower,
       latest.borrow_date AS BorrowDate;


// Q5. Find members who borrowed Harry Potter
MATCH (P:person)-[:BORROWED]->(B:book {name:"Harry Potter"})
RETURN P;


// Q6. Find members who borrowed more than one book
MATCH (P:person)-[r:BORROWED]->(B:book)
WITH P, COUNT(B) AS total_books
WHERE total_books > 1
RETURN P.name, total_books;


// Q7. Find members who joined after 1 January 2025
MATCH (P:person)
WHERE P.join_date > date("2025-01-01")
RETURN P.name, P.join_date;


// Q8. Drop Database
// Execute separately in system database:
// :use system
// SHOW DATABASES;
DROP DATABASE library;
