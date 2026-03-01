MATCH (f:Component {name:'Frontend'}), (api:Component {name:'API Gateway'})
CREATE (f)-[:DEPENDS_ON]->(api);

MATCH (api:Component {name:'API Gateway'}), (s:Component {name:'Student Service'})
CREATE (api)-[:DEPENDS_ON]->(s);
MATCH (api), (c:Component {name:'Course Service'})
CREATE (api)-[:DEPENDS_ON]->(c);
MATCH (api), (f:Component {name:'Financial Service'})
CREATE (api)-[:DEPENDS_ON]->(f);
MATCH (api), (d:Component {name:'Document Service'})
CREATE (api)-[:DEPENDS_ON]->(d);

MATCH (s:Component {name:'Student Service'}), (db:Component {name:'Relational DB'})
CREATE (s)-[:DEPENDS_ON]->(db);

MATCH (c:Component {name:'Course Service'}), (s), (db)
CREATE (c)-[:DEPENDS_ON]->(s)
CREATE (c)-[:DEPENDS_ON]->(db);

MATCH (f:Component {name:'Financial Service'}), (s), (c), (db)
CREATE (f)-[:DEPENDS_ON]->(s)
CREATE (f)-[:DEPENDS_ON]->(c)
CREATE (f)-[:DEPENDS_ON]->(db);

MATCH (d:Component {name:'Document Service'}), (s), (db), (b:Component {name:'Blob Storage'})
CREATE (d)-[:DEPENDS_ON]->(s)
CREATE (d)-[:DEPENDS_ON]->(db)
CREATE (d)-[:DEPENDS_ON]->(b);

MATCH (l:Component {name:'Logging & Monitoring'}), (s), (c), (f), (d)
CREATE (l)-[:DEPENDS_ON]->(s)
CREATE (l)-[:DEPENDS_ON]->(c)
CREATE (l)-[:DEPENDS_ON]->(f)
CREATE (l)-[:DEPENDS_ON]->(d);

MATCH (backup:Component {name:'Backup & Redundancy'}), (db), (b:Component {name:'Blob Storage'})
CREATE (backup)-[:DEPENDS_ON]->(db)
CREATE (backup)-[:DEPENDS_ON]->(b);