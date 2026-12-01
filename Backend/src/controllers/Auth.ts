import type { Request, Response } from "express";
import { authUseCases } from "../application/authComposition.js";

type Credentials = { userName: string; password: string };
export const signUp = async (req: Request<unknown, unknown, Credentials>, res: Response): Promise<void> => {
  try {
    const user = await authUseCases.register(req.body.userName, req.body.password);
    res.status(201).json({ message: "Account created", user });
  } catch (error) {
    if (typeof error === "object" && error !== null && "code" in error && error.code === "23505") {
      res.status(409).json({ message: "Username is unavailable" }); return;
    }
    console.error("Sign-up failed", error); res.status(500).json({ message: "Internal server error" });
  }
};
export const signIn = async (req: Request<unknown, unknown, Credentials>, res: Response): Promise<void> => {
  try {
    const result = await authUseCases.login(req.body.userName, req.body.password);
    if (!result) { res.status(401).json({ message: "Invalid username or password" }); return; }
    res.status(200).json({ message: "Login successful", ...result });
  } catch (error) {
    console.error("Sign-in failed", error); res.status(500).json({ message: "Internal server error" });
  }
};
