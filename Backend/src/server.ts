import "dotenv/config";
import express from "express";
import helmet from "helmet";
import rateLimit from "express-rate-limit";
import http from "http";
import { WebSocketServer } from "ws";
import AuthRouters from "./routers/Auth.js";
import LeaderboardRouters from "./routers/Leadboard.js";
import { setupWebSocket } from "./websocket/server.js";

const app = express();
app.disable("x-powered-by");
app.use(helmet());
app.use(express.json({ limit: "16kb", strict: true }));
app.use(rateLimit({ windowMs: 15 * 60 * 1000, limit: 300, standardHeaders: "draft-7", legacyHeaders: false }));
app.use(AuthRouters);
app.use(LeaderboardRouters);
app.use((_req, res) => { res.status(404).json({ message: "Not found" }); });
app.use((error: unknown, _req: express.Request, res: express.Response, _next: express.NextFunction) => {
  if (error instanceof SyntaxError) { res.status(400).json({ message: "Invalid JSON" }); return; }
  console.error("Unhandled request error", error);
  res.status(500).json({ message: "Internal server error" });
});

const server = http.createServer(app);
const wss = new WebSocketServer({ server, maxPayload: 16 * 1024, perMessageDeflate: false });
setupWebSocket(wss);
const port = Number(process.env.PORT ?? 3000);
server.listen(port, () => console.log(`API listening on port ${port}`));
