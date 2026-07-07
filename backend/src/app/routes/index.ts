import { Router } from "express";
import { userRoutes } from "../modules/user/user.route";
import { settingRoutes } from "../modules/setting/setting.route";
import { languageRoutes } from "../modules/language/language.route";
import { otpRoutes } from '../modules/otp/otp.route';
import { serviceRoutes } from '../modules/service/service.route';
import { fileRoutes } from '../modules/file/file.route';
import { adServiceRoutes } from '../modules/ad-service/ad.service.route';
import { notificationRoutes } from '../modules/notification/control-panel/notification.route';
import { paymentRoutes } from '../modules/payment/payment.router';
import { contactUsRoutes } from '../modules/contact-us/contact-us.route';

const router = Router();

const moduleRoutes = [
    {
        path: '/otp',
        route: otpRoutes
    },
    {
        path: '/user',
        route: userRoutes
    },
    {
        path: '/settings',
        route: settingRoutes
    },
    {
        path: '/language',
        route: languageRoutes
    },
    {
        path: '/service',
        route: serviceRoutes
    },
    {
        path: '/file',
        route: fileRoutes
    },
    {
        path: '/ad',
        route: adServiceRoutes
    },
    {
        path: '/notification',
        route: notificationRoutes
    },
    {
        path: '/payment',
        route: paymentRoutes
    },
    {
        path: '/contact-us',
        route: contactUsRoutes
    },
]

moduleRoutes.forEach((route) => router.use(route.path, route.route))

export default router;