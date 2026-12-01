import express from "express";
import rateLimit from "express-rate-limit";
import { signIn, signUp } from "../controllers/Auth.js";
import { credentialsSchema, signInSchema } from "../application/schemas/security.js";
import { validateBody } from "../middleware/validate.js";

const router = express.Router();
const authLimiter = rateLimit({ windowMs: 15 * 60 * 1000, limit: 10, standardHeaders: "draft-7", legacyHeaders: false, message: { message: "Too many authentication attempts. Try again later." } });
router.post("/sign_up", authLimiter, validateBody(credentialsSchema), signUp);
router.post("/sign_in", authLimiter, validateBody(signInSchema), signIn);
export default router;
