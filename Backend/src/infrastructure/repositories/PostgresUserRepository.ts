import { pool } from "../../config/db.js";
import type { User } from "../../models/User.js";
import type { PublicUser, UserRepository } from "../../domain/ports/AuthPorts.js";
export class PostgresUserRepository implements UserRepository {
  async findByUsername(userName: string): Promise<User | undefined> {
    const result = await pool.query<User>('SELECT id, username AS "userName", password, score FROM users WHERE username = $1', [userName]);
    return result.rows[0];
  }
  async create(userName: string, passwordHash: string): Promise<PublicUser> {
    const result = await pool.query<PublicUser>('INSERT INTO users (username, password) VALUES ($1, $2) RETURNING id, username AS "userName", score', [userName, passwordHash]);
    return result.rows[0]!;
  }
}
