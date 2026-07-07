import { catchAsync } from '../../../utils/catchAsync';
import AppError from '../../../errors/AppError';
import { HttpStatusCode } from 'axios';
import sendResponse from '../../../utils/sendResponse';
import httpStatus from 'http-status';
import { NotificationService } from './notification.service';
import { notificationEmitter } from '../../../services/notification.service';
import { User } from '../../user/user.model';

export class NotificationController {
    static postData = catchAsync(async (req, res) => {
        const { body } = req;
        const data = await NotificationService.postDataIntoDB(body);
        if (!data) {
            throw new AppError(HttpStatusCode.NotFound, 'Request Failed', `Request failed to ${body?._id ? 'update' : 'create'} notification!`);
        }
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `Notification ${body?._id ? 'updated' : 'created'} successfully`,
            data: data
        });
    });

    static sendNotification = catchAsync(async (req, res) => {
        const { body } = req;
        let userList;
        if(body?.type === "all") {
            userList = await User.find({role: "user", is_deleted: false, is_verified: true}).select('_id').lean();
        } else {
            userList = body?.selected_users
        }
        notificationEmitter.emit('sendBothPushAndNotificationToUsers', {
            users: userList,
            title: body?.title,
            message: body?.message,
            from: body?.from,
            type: body?.msg_type,
        });
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `Notification sent successfully`,
            data: undefined
        });
    });

    static getNotificationList = catchAsync(async (req, res) => {
        const { query } = req;
        const result = await NotificationService.getNotificationsFromDB(query);
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Data fetched Successfully',
            data: result
        });
    });

    static deleteData = catchAsync(async (req, res) => {
        const { query } = req;
        await NotificationService.deleteDataFromDB(query?._id as string);
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Notification deleted Successfully',
            data: undefined
        });
    });
}