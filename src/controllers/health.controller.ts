import { Request, Response } from 'express';

// Shallow liveness — no external calls, always fast. Good for uptime pings & Docker healthchecks.
export const getHealth = (req: Request, res: Response) => {
  res.status(200).json({
    status: 'ok',
    uptime: process.uptime(),
    timestamp: new Date().toISOString(),
  });
};
