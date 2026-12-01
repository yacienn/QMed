import pg from "pg";
const { Pool } = pg;

const required = ["DB_USER", "DB_HOST", "DB_NAME", "DB_PASSWORD"] as const;
for (const key of required) if (!process.env[key]) throw new Error(`${key} is required`);
const port = Number(process.env.DB_PORT ?? 5432);
if (!Number.isInteger(port) || port < 1 || port > 65535) throw new Error("DB_PORT must be a valid port");

export const pool = new Pool({
  user: process.env.DB_USER,
  host: process.env.DB_HOST,
  database: process.env.DB_NAME,
  password: process.env.DB_PASSWORD,
  port,
  max: 10,
  idleTimeoutMillis: 30_000,
  connectionTimeoutMillis: 5_000,
  statement_timeout: 10_000,
  ssl: process.env.DB_SSL === "true" ? { rejectUnauthorized: true } : undefined,
});
pool.on("error", error => console.error("Unexpected idle PostgreSQL client error", error));
