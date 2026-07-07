import express from 'express';
import auth from '../../middlewares/auth';
import validateRequest from '../../middlewares/validateRequest';
import { AdServiceController } from './ad.service.controller';
import { adServiceValidationSchema } from './ad.service.validation';

const router = express.Router();

router.post(
    '/create',
    auth('admin', 'employee', 'business'),
    validateRequest(adServiceValidationSchema.adServiceUpdateValidationSchema),
    AdServiceController.postData
);
router.patch(
    '/update',
    auth('admin', 'employee', 'business'),
    validateRequest(adServiceValidationSchema.adServiceUpdateValidationSchema),
    AdServiceController.postData
);
router.get(
    '/list/controller',
    auth('admin', 'employee', 'business'),
    AdServiceController.getListControlPanel
);
router.get(
    '/view',
    auth('user'),
    AdServiceController.getAdsForApp
);
router.get(
    '/',
    auth('admin', 'employee', 'business', 'user'),
    AdServiceController.getSingleData
);
router.delete(
    '/',
    auth('admin', 'employee', 'business'),
    AdServiceController.deleteData
);

export const adServiceRoutes = router;
