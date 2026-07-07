import express from 'express';
import auth from '../../../middlewares/auth';
import { NotificationController } from './notification.controller';
import { UserNotificationController } from '../user-notification/user.notification.controller';

const router = express.Router();

router.post('/create', auth('admin','employee'), NotificationController.postData);
router.post('/update', auth('admin','employee'), NotificationController.postData);
router.post('/send', auth('admin','employee',), NotificationController.sendNotification);
router.get('/list/control-panel',  NotificationController.getNotificationList);
router.delete('/delete', auth('admin','employee'), NotificationController.deleteData);

// user notification
router.post('/mark-as-read', auth('admin','employee','user','business'), UserNotificationController.markAsRead);
router.get('/list', auth('admin','employee','user','business'), UserNotificationController.getNotificationList);
router.delete('/', auth('admin','employee','user','business'), UserNotificationController.deleteData);

export const notificationRoutes = router;
