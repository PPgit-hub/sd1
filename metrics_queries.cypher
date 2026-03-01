// Fan-in (incoming dependencies)
MATCH (c:Component)
OPTIONAL MATCH (other)-[:DEPENDS_ON]->(c)
WITH c, COUNT(other) AS fan_in
SET c.fan_in = fan_in
RETURN c.name AS Component, c.fan_in AS Fan_in
ORDER BY c.fan_in DESC;

// Fan-out (outgoing dependencies)
MATCH (c:Component)
OPTIONAL MATCH (c)-[:DEPENDS_ON]->(other)
WITH c, COUNT(other) AS fan_out
SET c.fan_out = fan_out
RETURN c.name AS Component, c.fan_out AS Fan_out
ORDER BY c.fan_out DESC;

// Instability I = Fan-out / (Fan-in + Fan-out)
MATCH (c:Component)
SET c.instability = CASE WHEN (c.fan_in + c.fan_out) = 0 THEN 0 ELSE toFloat(c.fan_out)/(c.fan_in + c.fan_out) END
RETURN c.name AS Component, c.fan_in AS Fan_in, c.fan_out AS Fan_out, c.instability AS Instability
ORDER BY c.instability DESC;