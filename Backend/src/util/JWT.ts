import jwt from "jsonwebtoken";
import type { User, JwtPayload } from "../models/User.js";

const secret = process.env.JWT_SECRET;
if (!secret || Buffer.byteLength(secret) < 32) {
  throw new Error("JWT_SECRET must be configured with at least 32 bytes");
}

export const generateToken = (user: User): string => {
  const payload: JwtPayload = { id: user.id, userName: user.userName };
  return jwt.sign(payload, secret, { expiresIn: "1h", algorithm: "HS256", issuer: "quiz-api", audience: "quiz-client" });
};
