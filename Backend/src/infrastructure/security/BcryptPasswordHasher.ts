import bcrypt from "bcrypt";
import type { PasswordHasher } from "../../domain/ports/AuthPorts.js";
export class BcryptPasswordHasher implements PasswordHasher {
  hash(value: string): Promise<string> { return bcrypt.hash(value, 12); }
  verify(value: string, hash: string): Promise<boolean> { return bcrypt.compare(value, hash); }
}
