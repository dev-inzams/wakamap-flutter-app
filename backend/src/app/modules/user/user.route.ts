import express from 'express';
import auth from '../../middlewares/auth';
import { UserController } from './user.controller';

const router = express.Router();

router.post('/registration', UserController.createUser);
router.post('/login', UserController.login);
router.post('/check-identifier', UserController.checkUserIdentifier);
router.post('/password-update', auth('user', 'admin', 'business'), UserController.passwordUpdate);

router.post('/generate-place-code', auth('user', 'admin', 'business'), UserController.generatePlaceCodeFromLatLng);
router.post('/connect/decode-place-code', auth('user', 'admin', 'business'), UserController.decodePlaceCodeToLatLng);

router.get('/profile', auth('user', 'admin', 'business'), UserController.profile);
router.get('/', auth('admin'), UserController.userprofileById);
router.get('/list/business', auth('admin',), UserController.businessUserListAdminPanel);
router.get('/list', auth('admin',), UserController.userListAdminPanel);

router.patch('/update/admin', auth('admin'), UserController.businessUserUpdateAdminPanel);
router.patch('/profile', auth('user', 'admin', 'business'), UserController.userProfileUpdate);

router.delete('/', auth('admin'), UserController.userProfileDelete);


export const userRoutes = router;
