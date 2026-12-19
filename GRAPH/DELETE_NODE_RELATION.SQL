// Delete a node without relationships
MATCH (s:Student {name: "Anuja"})
DELETE s;

// Delete a relationship
MATCH (s:Student)-[r:FRIEND_OF]->(f:Student)
DELETE r;

// Delete node with all relationships
MATCH (s:Student {name: "Anuja"})
DETACH DELETE s;

// Delete all graph data
MATCH (n)
DETACH DELETE n;