import mongoose, { Types } from 'mongoose';
import AppError from '../../errors/AppError';
import httpStatus from 'http-status';
import { generateUid } from '../../utils/helpers';
import { IServiceCategory } from './service.category.interface';
import ServiceCategory from './service.category.model';

export class ServiceCategoryService {
    static async getCategoryForAdminFromDB(query: any) {
        let search = {};
        if (query?.search) {
            search = {
                $or: [
                    { 'uid': { $regex: new RegExp(query?.search, 'i') } },
                    { 'name': { $regex: new RegExp(query?.search, 'i') } },
                ]
            };
        }
        const data = ServiceCategory.aggregate([
            {
                $match: {
                    is_deleted: false,
                }
            },
            ...((query?._id) ? [
                {
                    $match: {
                        _id: new mongoose.Types.ObjectId(query?._id as string)
                    }
                }
            ] : []),
            {
                $match: search
            },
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
        const specialists = await ServiceCategory.aggregatePaginate(data, options);
        return query?._id ? specialists?.docs[0] : specialists;
    }

    static async getCategoryDataWithoutPaginate(query: any) {
        let search = {};
        if (query?.search) {
            search = {
                $or: [
                    { 'name': { $regex: new RegExp(query?.search, 'i') } },
                ]
            };
        }
        const specialists = await ServiceCategory.aggregate([
            ...((query?._id) ? [
                {
                    $match: {
                        _id: new mongoose.Types.ObjectId(query?._id as string)
                    }
                }
            ] : []),
            {
                $match: {
                    is_deleted: false,
                    status: true,
                }
            },
            {
                $match: search
            },
            ...((query?.onlyName === 'true') ? [
                {
                    $project: {
                        name: 1
                    }
                }
            ] : [
                {
                    $project: {
                        __v: 0
                    }
                }
            ])
        ]);
        return query?._id ? specialists[0] : specialists;
    }

    static async postCategory(body: IServiceCategory) {
        let data;
        if (body._id) {
            data = await ServiceCategory.findByIdAndUpdate(body._id, { ...body, uid: undefined }, { new: true }).lean();
        } else {
            const uid = await generateUid(`SC-`, ServiceCategory, 4);
            data = await ServiceCategory.create({ ...body, uid, status: true, is_deleted: false });
        }
        return data;
    }

    static async deleteCategoryFromDB(categoryId: string | Types.ObjectId) {
        const category = await ServiceCategory.findById(categoryId).lean();
        if (!category) {
            throw new AppError(
                httpStatus.NOT_FOUND,
                'Request failed',
                'Category not found!'
            );
        }
        const result = await ServiceCategory.findByIdAndUpdate(categoryId, { is_deleted: true }, { new: true }).lean();
        return result;
    }
}