import express from 'express';
import validateRequest from '../../middlewares/validateRequest';
import auth from '../../middlewares/auth';
import { SettingValidations } from './setting.validation';
import { SettingControllers } from './setting.controller';


const router = express.Router();

router.post('/',
    auth('admin', 'employee'),
    validateRequest(SettingValidations.postSettingValidationSchema),
    SettingControllers.postSettings
);
router.get('/',
    auth('admin', 'employee'),
    SettingControllers.getSettings
);
router.get('/site',
    SettingControllers.getSiteSettings
);
router.get('/admin-dashboard',
    auth('admin', 'employee'),
    SettingControllers.adminDashboard
);
router.get('/business/user-dashboard',
    auth('business'),
    SettingControllers.businessUserDashboard
);


export const settingRoutes = router;