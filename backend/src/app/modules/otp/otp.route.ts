import express from 'express';
import auth from '../../middlewares/auth';
import { UserController } from '../user/user.controller';

const router = express.Router();

router.post('/send', UserController.sendOTP);
router.post('/forget-password/send-otp', UserController.forgetPasswordOTPSend)
router.post('/verify', UserController.verifyOTP);

export const otpRoutes = router;
