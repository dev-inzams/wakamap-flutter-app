import mongoose, { Types } from 'mongoose';
import Notification from './notification.model';
import { checkIdValidOrNot } from '../../../utils/helpers';
import AppError from '../../../errors/AppError';
import httpStatus from 'http-status';
import { HttpStatusCode } from 'axios';
import { TUserNotification } from '../user-notification/user.notification.interface';

export class NotificationService {
    static async getNotificationsFromDB(query: any) {
        let search = {};
        const filter: any = {
            is_delete: false,
        };
        if (query?.search) {
            search = {
                $or: [
                    { 'title': { $regex: new RegExp(query?.search, 'i') } },
                    { 'message': { $regex: new RegExp(query?.search, 'i') } }
                ]
            };
        }
        const data = Notification.aggregate([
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
                    createdAt: 1
                }
            }
        ]);
        const options = {
            page: query.page || 1,
            limit: query.size || 20,
            sort: { createdAt: -1 }
        };
        const list = await Notification.aggregatePaginate(data, options);
        return query?._id ? list?.docs[0] : list;
    }

    static async postDataIntoDB(body: TUserNotification) {
        let data;
        if (body?._id) {
            data = await Notification.findByIdAndUpdate(body._id, { ...body, _id: undefined }, { new: true }).lean();
        } else {
            delete body?._id;
            data = await Notification.create({ ...body });
        }
        return data;
    }

    static async deleteDataFromDB(_id: string | Types.ObjectId) {
        checkIdValidOrNot(_id as string);
        if (!_id) {
            throw new AppError(HttpStatusCode.BadRequest, 'Request Failed', 'Please provide valid _id!');
        }
        const notification = await Notification.findByIdAndUpdate(_id, { is_delete: true }, { new: true }).lean();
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