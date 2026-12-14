CREATE TABLE IF NOT EXISTS items (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL
);

INSERT INTO items (name)
SELECT seed.name
FROM (VALUES ('First demo item'), ('Second demo item'), ('Third demo item')) AS seed(name)
WHERE NOT EXISTS (SELECT 1 FROM items);
