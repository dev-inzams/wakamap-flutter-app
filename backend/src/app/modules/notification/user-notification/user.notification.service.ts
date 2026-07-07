import mongoose, { Types } from 'mongoose';
import UserNotification from './user.notification.model';
import { checkIdValidOrNot } from '../../../utils/helpers';
import AppError from '../../../errors/AppError';
import httpStatus from 'http-status';
import { HttpStatusCode } from 'axios';
import { TUserNotification } from './user.notification.interface';

export class UserNotificationService {
    static async getUserNotificationsFromDB(query: any, user: any) {
        let search = {};
        const filter: any = {
            is_delete: false,
            user: user?._id
        };
        if (query?.search) {
            search = {
                $or: [
                    { 'title': { $regex: new RegExp(query?.search, 'i') } },
                    { 'message': { $regex: new RegExp(query?.search, 'i') } }
                ]
            };
        }
        const data = UserNotification.aggregate([
            ...((query?._id) ? [
                {
                    $match: {
                        _id: new mongoose.Types.ObjectId(query?._id as string)
                    }
                }
            ] : []),
            {
                $match: filter
            },
            {
                $match: search
            },
            {
                $project: {
                    title: 1,
                    message: 1,
                    is_read: 1,
                    createdAt: 1,
                    updatedAt: 1
                }
            }
        ]);
        const options = {
            page: query.page || 1,
            limit: query.size || 10,
            sort: { createdAt: -1 }
        };
        const list = await UserNotification.aggregatePaginate(data, options);
        return query?._id ? list?.docs[0] : list;
    }

    static async markAsRead(body: any) {
        const data = await UserNotification.findByIdAndUpdate(
            body._id,
            { is_read: true },
            { new: true }
        ).select("title message is_read").lean();
        return data;
    }

    static async createUserNotificationIntoDB(body: TUserNotification) {
        delete body?._id;
        const data = await UserNotification.create({ ...body });
        return data;
    }

    static async deleteDataFromDB(_id: string | Types.ObjectId) {
        checkIdValidOrNot(_id as string);
        if (!_id) {
            throw new AppError(HttpStatusCode.BadRequest, 'Request Failed', 'Please provide valid _id!');
        }
        const notification = await UserNotification.findByIdAndUpdate(_id, { is_deleted: true }, { new: true }).lean();
        if (!notification) {
            throw new AppError(
                httpStatus.NOT_FOUND,
                'Request failed',
                'Data not found!'
            );
        }
        return notification;
    }
}