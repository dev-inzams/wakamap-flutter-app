import express from 'express';
import { PaymentController } from './payment.controller';

const router = express.Router();

router.post(
    '/oduwagateway/callback',
    PaymentController.oduwaGatewayCallBack,
);

export const paymentRoutes = router;
