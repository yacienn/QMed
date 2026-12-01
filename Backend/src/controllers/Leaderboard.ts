import type { Request, Response } from "express";
import { getLeaderboard } from "../service/GameResult_service.js";
import { leaderboardQuerySchema } from "../application/schemas/security.js";

export const getLeaderboardHandler = async (req: Request, res: Response): Promise<void> => {
  const parsed = leaderboardQuerySchema.safeParse(req.query);
  if (!parsed.success) { res.status(400).json({ message: "Invalid limit; expected an integer from 1 to 100" }); return; }
  try {
    const leaderboard = await getLeaderboard(parsed.data.limit);
    res.status(200).json({ leaderboard });
  } catch (error) {
    console.error("Leaderboard query failed", error);
    res.status(500).json({ message: "Internal server error" });
  }
};
