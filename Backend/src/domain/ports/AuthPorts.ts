import type { User } from "../../models/User.js";
export type PublicUser = Pick<User, "id" | "userName" | "score">;
export interface UserRepository {
  findByUsername(userName: string): Promise<User | undefined>;
  create(userName: string, passwordHash: string): Promise<PublicUser>;
}
export interface PasswordHasher { hash(value: string): Promise<string>; verify(value: string, hash: string): Promise<boolean>; }
export interface TokenIssuer { issue(user: User): string; }
