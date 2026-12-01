import jwt from "jsonwebtoken";
import type { Request, Response, NextFunction } from "express";
import type { JwtPayload } from "../models/User.js";

const secret = process.env.JWT_SECRET;
export const authentication = (req: Request, res: Response, next: NextFunction): void => {
  const [scheme, token, ...extra] = (req.headers.authorization ?? "").split(" ");
  if (!secret || scheme !== "Bearer" || !token || extra.length) {
    res.status(401).json({ message: "Unauthorized" });
    return;
  }
  try {
    const decoded = jwt.verify(token, secret, { algorithms: ["HS256"], issuer: "quiz-api", audience: "quiz-client" });
    if (typeof decoded === "string" || typeof decoded.id !== "number" || typeof decoded.userName !== "string") throw new Error("Invalid claims");
    req.user = decoded as JwtPayload;
    next();
  } catch {
    res.status(401).json({ message: "Unauthorized" });
  }
};
