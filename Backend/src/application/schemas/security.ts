import { z } from "zod";

export const credentialsSchema = z.object({
  userName: z.string().trim().min(3).max(32).regex(/^[\p{L}\p{N}_-]+$/u),
  password: z.string().min(12).max(128),
}).strict();

export const signInSchema = z.object({ userName: z.string().trim().min(1).max(32), password: z.string().min(1).max(128) }).strict();

export const leaderboardQuerySchema = z.object({
  limit: z.coerce.number().int().min(1).max(100).default(15),
});

const base = z.object({ type: z.string() });
export const clientMessageSchema = z.discriminatedUnion("type", [
  base.extend({ type: z.literal("auth"), token: z.string().min(1).max(4096) }),
  base.extend({ type: z.literal("create_room") }),
  base.extend({ type: z.literal("get_subjects") }),
  base.extend({ type: z.literal("configure_quiz"), subject: z.string().min(1).max(40), chapters: z.array(z.number().int().positive()).min(1).max(30) }),
  base.extend({ type: z.literal("join"), roomId: z.string().regex(/^[A-Z0-9]{6}$/) }),
  base.extend({ type: z.literal("left") }),
  base.extend({ type: z.literal("ready"), ready: z.boolean().optional() }),
  base.extend({ type: z.literal("start_game") }),
  base.extend({ type: z.literal("answer"), answerId: z.number().int().positive() }),
  base.extend({ type: z.literal("next_question") }),
  base.extend({ type: z.literal("message"), message: z.string().min(1).max(300) }),
  base.extend({ type: z.literal("rematch") }),
  base.extend({ type: z.literal("kick_player"), targetUserName: z.string().min(3).max(32) }),
]);
