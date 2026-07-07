import express from 'express';
import auth from '../../middlewares/auth';
import validateRequest from '../../middlewares/validateRequest';
import { serviceValidationSchema } from './service.validation';
import { ServiceController } from './service.controller';
import { ServiceCategoryController } from '../service-category/service.category.controller';
import { serviceCategoryValidationSchema } from '../service-category/service.category.validation';

const router = express.Router();

router.post(
    '/create',
    auth('admin', 'employee', 'business'),
    validateRequest(serviceValidationSchema.createValidationSchema),
    ServiceController.postData
);
router.patch(
    '/update',
    auth('admin', 'employee', 'business'),
    validateRequest(serviceValidationSchema.updateValidationSchema),
    ServiceController.postData
);
router.get(
    '/list/controller',
    auth('admin', 'employee', 'business'),
    ServiceController.getListController
);
router.get(
    '/list',
    auth('user', 'business'),
    ServiceController.getServiceList
);
router.get(
    '/profile/list',
    auth('business'),
    ServiceController.getServiceProfileList
);
router.delete(
    '/',
    auth('admin', 'employee', 'business'),
    ServiceController.deleteData
);

// category
router.post(
    '/category/create',
    auth('admin', 'employee'),
    validateRequest(serviceCategoryValidationSchema.createCategoryValidationSchema),
    ServiceCategoryController.postData
);
router.patch(
    '/category/update',
    auth('admin', 'employee'),
    validateRequest(serviceCategoryValidationSchema.updateCategoryValidationSchema),
    ServiceCategoryController.postData
);
router.get(
    '/category/list/admin',
    ServiceCategoryController.getListAdmin
);
router.get(
    '/category/list',
    ServiceCategoryController.getListWithoutPaginate
);
router.delete(
    '/category',
    auth('admin', 'employee'),
    ServiceCategoryController.deleteData
);

export const serviceRoutes = router;
