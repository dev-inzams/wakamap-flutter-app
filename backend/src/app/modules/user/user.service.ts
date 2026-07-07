import { User } from './user.model';
import AppError from '../../errors/AppError';
import { HttpStatusCode } from 'axios';
import mongoose, { Types } from 'mongoose';

export class UserService {
    static async createNewUser(payload: any) {
        const newUser = await User.create({
            name: payload.name,
            email: payload.email,
            phone: payload.phone,
            password: payload.password,
            role: payload.role,
            fcm_token: payload.fcm_token,
        })
        if (!newUser) {
            throw new AppError(HttpStatusCode.BadRequest, 'Request Failed', 'Failed to create account! Please try again.');
        }
        return newUser;
    }

    static async findUserById(_id: string|Types.ObjectId) {
        const user = await User.findById(_id).lean();
        if (!user) {
            throw new AppError(HttpStatusCode.NotFound, 'Request Failed', 'User not found!');
        }
        return user;
    }

    static async findUserByPhoneNumber(phone: string, errorMsg: boolean = true) {
        const user = await User.findOne({ phone }).lean();
        if (!user && errorMsg) {
            throw new AppError(HttpStatusCode.NotFound, 'Request Failed', 'User not found!');
        }
        return user;
    }

    static async findUserByEmail(email: string, errorMsg: boolean = true) {
        const user = await User.findOne({ email: email?.trim().toLowerCase() }).lean();
        if (!user && errorMsg) {
            throw new AppError(HttpStatusCode.NotFound, 'Request Failed', 'User not found!');
        }
        return user;
    }

    static async updateUserProfile({query,updateDocument,session=undefined}: any) {
        const options = {
            new: true,
            session
        }
        const updatedUser = await User.findOneAndUpdate(
            query,
            updateDocument,
            options
        ).lean();
        return updatedUser;
    }

    static async deleteUserFromDB(_id: string|Types.ObjectId) {
        const user = await User.findByIdAndUpdate(_id, { is_deleted: true }).lean();
        if (!user) {
            throw new AppError(HttpStatusCode.NotFound, 'Request Failed', 'User not found!');
        }
        return user;
    }

    static async getBusinessUserListForAdmin(query: any) {
        let search = {};
        if (query?.search) {
            search = {
                $or: [
                    { 'name': { $regex: new RegExp(query?.search, 'i') } },
                    { 'email': { $regex: new RegExp(query?.search, 'i') } },
                    { 'phone': { $regex: new RegExp(query?.search, 'i') } },
                    { 'status': { $regex: new RegExp(query?.search, 'i') } },
                ]
            };
        }
        const data = User.aggregate([
            ...((query?._id) ? [
                {
                    $match: {
                        _id: new mongoose.Types.ObjectId(query?._id as string)
                    }
                },
                {
                    $project: {
                        __v: 0,
                        password: 0,
                    }
                },
            ] : [
                {
                    $match: {
                        role: 'business',
                        is_deleted: false
                    }
                },
                {
                    $project: {
                        _id: 1,
                        uid: 1,
                        image: 1,
                        name: 1,
                        email: 1,
                        phone: 1,
                        status: 1,
                        role: 1,
                    }
                },
                {
                    $match: search
                },
            ]),
        ]);
        const options = {
            page: query.page || 1,
            limit: query.size || 20,
            sort: { createdAt: -1 }
        };
        const users = await User.aggregatePaginate(data, options);
        return query?._id ? users?.docs[0] : users;
    }

    static async getUserListForAdmin(query: any) {
        let search = {};
        let filter: any = {}
        if (query?.search) {
            search = {
                $or: [
                    { 'name': { $regex: new RegExp(query?.search, 'i') } },
                    { 'email': { $regex: new RegExp(query?.search, 'i') } },
                    { 'phone': { $regex: new RegExp(query?.search, 'i') } },
                    { 'status': { $regex: new RegExp(query?.search, 'i') } },
                ]
            };
        }
        if (query?.status) {
            filter = { status: query?.status };
        }
        let sortValue = -1;
        switch (query?.sort) {
            case 'new_user':
                sortValue = -1;
                break;
            case 'old_user':
                sortValue = 1;
                break;
        }
        const data = User.aggregate([
            ...((query?._id) ? [
                {
                    $match: {
                        _id: new mongoose.Types.ObjectId(query?._id as string)
                    }
                },
                {
                    $project: {
                        __v: 0,
                        password: 0,
                    }
                },
            ] : [
                {
                    $match: {
                        role: 'user',
                        is_deleted: false,
                        ...filter
                    }
                },
                {
                    $project: {
                        _id: 1,
                        uid: 1,
                        image: 1,
                        name: 1,
                        email: 1,
                        phone: 1,
                        status: 1,
                        role: 1,
                        createdAt: 1
                    }
                },
                {
                    $match: search
                },
            ]),
        ]);
        const options = {
            page: query.page || 1,
            limit: query.size || 20,
            sort: { createdAt: sortValue }
        };
        const users = await User.aggregatePaginate(data, options);
        return query?._id ? users?.docs[0] : users;
    }
}
