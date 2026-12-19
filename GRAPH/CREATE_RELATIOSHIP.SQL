// Create relationship between student and college
MATCH (s:Student {name: "Anuja"})
MATCH (c:College {name: "IMCC"})
CREATE (s)-[:STUDIES_AT]->(c)
RETURN s, c;

// Create relationship with properties
MATCH (s:Student {name: "Anuja"})
MATCH (c:College {name: "IMCC"})
CREATE (s)-[:STUDIES_AT {
    year: 2026,
    course: "MCA"
}]->(c);

// Create friendship
MATCH (s1:Student {name: "Anuja"})
MATCH (s2:Student {name: "Priya"})
CREATE (s1)-[:FRIEND_OF]->(s2);

// Display relationships
MATCH (s:Student)-[r]->(n)
RETURN s, r, n;

// Display relationship type
MATCH (s)-[r]->(n)
RETURN type(r);

// Display outgoing relationships
MATCH (s:Student)-[r]->(n)
RETURN s, r, n;

// Display incoming relationships
MATCH (s:Student)<-[r]-(n)
RETURN s, r, n;

// Display relationships in either direction
MATCH (s:Student)-[r]-(n)
RETURN s, r, n;