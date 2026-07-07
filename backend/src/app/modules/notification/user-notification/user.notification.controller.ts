import { catchAsync } from '../../../utils/catchAsync';
import AppError from '../../../errors/AppError';
import { HttpStatusCode } from 'axios';
import sendResponse from '../../../utils/sendResponse';
import httpStatus from 'http-status';
import { UserNotificationService } from './user.notification.service';
import { checkIdValidOrNot } from '../../../utils/helpers';


export class UserNotificationController {
    static markAsRead = catchAsync(async (req, res) => {
        const { body } = req;
        if (!body?._id) {
            throw new AppError(HttpStatusCode.BadRequest, 'Request Failed', 'Please provide valid _id!');
        }
        checkIdValidOrNot(body?._id as string);
        const data = await UserNotificationService.markAsRead(body);
        if (!data) {
            throw new AppError(HttpStatusCode.NotFound, 'Request Failed', `Request failed to mark the notification!`);
        }
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `Notification marked successfully`,
            data: data
        });
    });

    static getNotificationList = catchAsync(async (req, res) => {
        const { query } = req;
        const { user } = res.locals;
        const result = await UserNotificationService.getUserNotificationsFromDB(query,user);
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Data fetched Successfully',
            data: result
        });
    });

    static deleteData = catchAsync(async (req, res) => {
        const { query } = req;
        await UserNotificationService.deleteDataFromDB(query?._id as string);
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Notification deleted Successfully',
            data: undefined
        });
    });
}