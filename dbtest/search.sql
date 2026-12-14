-- pgvector, параметры задаёт доверенный сервис
SELECT c.id, c.body
FROM chunks c
WHERE c.tenant = $1 AND c.active
  AND EXISTS (SELECT 1 FROM grants g
              WHERE g.doc = c.doc AND g.tenant = c.tenant
                AND g.reader = $2)
ORDER BY c.embedding <=> $3::vector
LIMIT 5;