import { AuthUseCases } from "../application/use-cases/AuthUseCases.js";
import { PostgresUserRepository } from "../infrastructure/repositories/PostgresUserRepository.js";
import { BcryptPasswordHasher } from "../infrastructure/security/BcryptPasswordHasher.js";
import { generateToken } from "../util/JWT.js";
import type { TokenIssuer } from "../domain/ports/AuthPorts.js";
const tokens: TokenIssuer = { issue: generateToken };
export const authUseCases = new AuthUseCases(new PostgresUserRepository(), new BcryptPasswordHasher(), tokens);
