import type { PasswordHasher, TokenIssuer, UserRepository, PublicUser } from "../../domain/ports/AuthPorts.js";
export class AuthUseCases {
  constructor(private readonly users: UserRepository, private readonly passwords: PasswordHasher, private readonly tokens: TokenIssuer) {}
  async register(userName: string, password: string): Promise<PublicUser> {
    const hash = await this.passwords.hash(password);
    return this.users.create(userName, hash);
  }
  async login(userName: string, password: string): Promise<{ token: string; user: PublicUser } | undefined> {
    const user = await this.users.findByUsername(userName);
    if (!user || !(await this.passwords.verify(password, user.password))) return undefined;
    return { token: this.tokens.issue(user), user: { id: user.id, userName: user.userName, score: user.score } };
  }
}
