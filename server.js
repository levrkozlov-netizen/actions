const express = require("express");
const { Pool } = require("pg");

const app = express();
const port = Number(process.env.APP_PORT || 3000);

const pool = new Pool({
  host: process.env.DB_HOST || "db",
  port: Number(process.env.DB_PORT || 5432),
  database: process.env.DB_NAME || "myapp",
  user: process.env.DB_USER || "app_user",
  password: process.env.DB_PASSWORD || "change_me"
});

app.get("/health", async (_req, res) => {
  try {
    await pool.query("SELECT 1");
    res.status(200).json({ status: "ok", database: "connected" });
  } catch (error) {
    res.status(503).json({ status: "error", database: "disconnected" });
  }
});

app.get("/api/items", async (_req, res) => {
  try {
    const result = await pool.query("SELECT id, name FROM items ORDER BY id");
    res.json(result.rows);
  } catch (error) {
    res.status(500).json({ error: "Could not read items" });
  }
});

app.get("/api/items/count", async (_req, res) => {
  try {
    const result = await pool.query("SELECT COUNT(*)::int AS count FROM items");
    res.type("text").send(String(result.rows[0].count));
  } catch (error) {
    res.status(500).send("database query failed");
  }
});

app.listen(port, "0.0.0.0", () => {
  console.log(`Demo API listening on port ${port}`);
});
