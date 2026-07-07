import mongoose, { Types } from 'mongoose';
import AppError from '../../errors/AppError';
import httpStatus from 'http-status';
import { generateUid } from '../../utils/helpers';
import { IService } from './service.interface';
import Service from './service.model';

export class ServiceService {
    static async getServicesForControllerFromDB(query: any, user: any) {
        let search = {};
        let filter = {};
        if (query?.search) {
            search = {
                $or: [
                    { 'uid': { $regex: new RegExp(query?.search, 'i') } },
                    { 'name': { $regex: new RegExp(query?.search, 'i') } },
                ]
            };
        }
        if (query?.category) {
            filter = {
                category: new mongoose.Types.ObjectId(query?.category as string),
            };
        }
        if (user?.role === "business") {
            filter = {
                business_user: user?._id,
                is_deleted: false,
            };
        }
        const data = Service.aggregate([
            ...((query?._id) ? [
                {
                    $match: {
                        _id: new mongoose.Types.ObjectId(query?._id as string)
                    }
                }
            ] : []),
            ...((query?.category) ? [
                {
                    $match: filter
                },
            ] : []),
            ...(user?.role === "business" ? [
                {
                    $match: filter
                },
            ] : []),
            {
                $match: search
            },
            {
                $lookup: {
                    from: "service_categories",
                    let: {"category": "$category"},
                    pipeline: [
                        {
                            $match: {
                                $expr: {
                                    $eq: ["$_id", "$$category"]
                                }
                            }
                        },
                        {
                            $project: {
                                name: 1
                            }
                        }
                    ],
                    as: "category"
                }
            },
            { $unwind: { path: '$category', preserveNullAndEmptyArrays: true } },
            {
                $lookup: {
                    from: "users",
                    let: {"business_user": "$business_user"},
                    pipeline: [
                        {
                            $match: {
                                $expr: {
                                    $eq: ["$_id", "$$business_user"]
                                }
                            }
                        },
                        {
                            $project: {
                                name: 1
                            }
                        }
                    ],
                    as: "business_user"
                }
            },
            { $unwind: { path: '$business_user', preserveNullAndEmptyArrays: true } },
            {
                $project: {
                    __v: 0
                }
            }
        ]);
        const options = {
            page: query.page || 1,
            limit: query.size || 10,
            sort: { createdAt: -1 }
        };
        const specialists = await Service.aggregatePaginate(data, options);
        return query?._id ? specialists?.docs[0] : specialists;
    }

    static async getServicesDataList(query: any) {
        let search = {};
        let filter = {};
        if (query?.search) {
            search = {
                $or: [
                    { 'name': { $regex: new RegExp(query?.search, 'i') } },
                ]
            };
        }
        if (query?.category) {
            filter = {
                category: new mongoose.Types.ObjectId(query?.category as string),
            };
        }
        const services = Service.aggregate([
            ...((query?._id) ? [
                {
                    $match: {
                        _id: new mongoose.Types.ObjectId(query?._id as string)
                    }
                },
            ] : []),
            ...((query?.category) ? [
                {
                    $match: filter
                },
            ] : []),
            {
                $match: {
                    is_deleted: false,
                    status: "approved",
                }
            },
            {
                $match: search
            },
            {
                $lookup: {
                    from: "service_categories",
                    let: {"category": "$category"},
                    pipeline: [
                        {
                            $match: {
                                $expr: {
                                    $eq: ["$_id", "$$category"]
                                }
                            }
                        },
                        {
                            $project: {
                                name: 1
                            }
                        }
                    ],
                    as: "category"
                }
            },
            { $unwind: { path: '$category', preserveNullAndEmptyArrays: true } },
            ...((query?.onlyName === 'true') ? [
                {
                    $project: {
                        name: 1,
                        contacts: 1,
                        address: 1,
                    }
                }
            ] : [
                {
                    $project: {
                        __v: 0,
                        business_user: 0,
                        status: 0,
                        is_deleted: 0,
                        location: 0,
                    }
                }
            ])
        ]);
        const options = {
            page: query.page || 1,
            limit: query.size || 10,
            sort: { createdAt: -1 }
        };
        const result = await Service.aggregatePaginate(services, options);
        return query?._id ? result?.docs[0] : result;
    }

    static async getServicesProfileListFromDB(query: any, user: any) {
        let search = {};
        let filter = {};
        if (query?.search) {
            search = {
                $or: [
                    { 'name': { $regex: new RegExp(query?.search, 'i') } },
                ]
            };
        }
        if (query?.category) {
            filter = {
                category: new mongoose.Types.ObjectId(query?.category as string),
            };
        }
        const services = Service.aggregate([
            ...((query?._id) ? [
                {
                    $match: {
                        _id: new mongoose.Types.ObjectId(query?._id as string)
                    }
                },
            ] : []),
            {
                $match: {
                    is_deleted: false,
                    status: "approved",
                    business_user: user?._id,
                }
            },
            {
                $match: filter
            },
            {
                $match: search
            },
            ...((query?.onlyName === 'true') ? [
                {
                    $project: {
                        name: 1,
                        uid: 1,
                    }
                }
            ] : [
                {
                    $project: {
                        __v: 0,
                        is_deleted: 0,
                        location: 0,
                    }
                }
            ])
        ]);
        const options = {
            page: query.page || 1,
            limit: query.size || 10,
            sort: { createdAt: -1 }
        };
        const result = await Service.aggregatePaginate(services, options);
        return query?._id ? result?.docs[0] : result;
    }

    static async postService(body: IService) {
        let data;
        if (body._id) {
            let location;
            if(body?.position?.lng && body?.position?.lat) {
                location = {
                    type: "Point",
                    coordinates: [body.position.lng, body.position.lat]
                }
            }
            data = await Service.findByIdAndUpdate(body._id, { ...body, location, status: "pending", uid: undefined }, { new: true }).lean();
        } else {
            const uid = await generateUid(`S-`, Service, 4);
            const location = {
                type: "Point",
                coordinates: [body.position.lng, body.position.lat]
            }
            data = await Service.create({ ...body, location, uid, is_deleted: false });
        }
        return data;
    }

    static async deleteServiceFromDB(serviceId: string | Types.ObjectId) {
        const service = await Service.findById(serviceId).lean();
        if (!service) {
            throw new AppError(
                httpStatus.NOT_FOUND,
                'Request failed',
                'Service not found!'
            );
        }
        const result = await Service.findByIdAndUpdate(serviceId, { is_deleted: true }, { new: true }).lean();
        return result;
    }
}