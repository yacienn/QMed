import type { Request, Response, NextFunction } from "express";
import type { ZodType } from "zod";

export function validateBody(schema: ZodType) {
  return (req: Request, res: Response, next: NextFunction): void => {
    const parsed = schema.safeParse(req.body);
    if (!parsed.success) {
      res.status(400).json({ message: "Invalid request body", issues: parsed.error.issues.map(({ path, code }) => ({ path, code })) });
      return;
    }
    req.body = parsed.data;
    next();
  };
}
