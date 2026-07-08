import { Router } from 'express';
import { getHealth } from '../controllers/health.controller';

const router = Router();
router.get('/', getHealth); // Public: shallow liveness check

export { router as healthRouter };
