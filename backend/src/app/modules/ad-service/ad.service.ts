import mongoose, { Types } from 'mongoose';
import AppError from '../../errors/AppError';
import httpStatus from 'http-status';
import { generateUid } from '../../utils/helpers';
import { IAdService } from './ad.service.interface';
import AdService from './ad.service.model';
import UserAdsTrack from './ad.view.track.model';
import { HttpStatusCode } from 'axios';

export class AdServices {
    static async getListForControlPanelFromDB(query: any, user: any) {
        let search = {};
        let filter = {};
        if (query?.search) {
            search = {
                $or: [
                    { 'uid': { $regex: new RegExp(query?.search, 'i') } },
                    { 'business_user.email': { $regex: new RegExp(query?.search, 'i') } },
                    { 'business_profile_service.name': { $regex: new RegExp(query?.search, 'i') } },
                    { 'coupon_code': { $regex: new RegExp(query?.search, 'i') } }
                ]
            };
        }
        if (user?.role === 'business') {
            filter = {
                business_user: user?._id,
                is_deleted: false
            };
        }
        if (query?.status) {
            filter = {
                ...filter,
                status: query?.status
            };
        }
        const data = AdService.aggregate([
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
                $lookup: {
                    from: 'services',
                    let: { service_id: '$business_profile_service' },
                    pipeline: [
                        {
                            $match: {
                                $expr: {
                                    $eq: ['$_id', '$$service_id']
                                }
                            }
                        },
                        {
                            $project: {
                                name: 1,
                                _id: 0
                            }
                        }
                    ],
                    as: 'business_profile_service'
                }
            },
            { $unwind: { path: '$business_profile_service', preserveNullAndEmptyArrays: true } },
            {
                $lookup: {
                    from: 'users',
                    let: { user_id: '$business_user' },
                    pipeline: [
                        {
                            $match: {
                                $expr: {
                                    $eq: ['$_id', '$$user_id']
                                }
                            }
                        },
                        {
                            $project: {
                                name: 1,
                                email: 1,
                                _id: 0
                            }
                        }
                    ],
                    as: 'business_user'
                }
            },
            { $unwind: { path: '$business_user', preserveNullAndEmptyArrays: true } },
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
        const specialists = await AdService.aggregatePaginate(data, options);
        return query?._id ? specialists?.docs[0] : specialists;
    }

    static async getAdsForUser(user: any) {
        const ads = await AdService.aggregate([
            {
                $match: {
                    status: 'approved',
                    is_deleted: false,
                    'time_range.start': { $lte: new Date() },
                    'time_range.end': { $gte: new Date() }
                }
            },
            {
                $lookup: {
                    from: 'user_ads_tracks',
                    let: { ads: '$_id' },
                    pipeline: [
                        {
                            $match: {
                                $expr: {
                                    $and: [
                                        {$eq: ['$ads', '$$ads']},
                                        {$gt: ['$date_time', new Date(new Date().setHours(0, 0, 0, 0))]}
                                    ]
                                }
                            }
                        }
                    ],
                    as: 'user_ads_track'
                }
            },
            {
                $addFields: {
                    totalAdsViews: {
                        $size: '$user_ads_track'
                    },
                    userViews: {
                        $size: {
                            $filter: {
                                input: '$user_ads_track',
                                as: 'track',
                                cond: { $eq: ['$$track.user', user?._id] }
                            }
                        }
                    }
                }
            },
            {
                $match: {
                    $expr: {
                        $and: [
                            {$lte: ["$userViews", 5]},
                            {$gt: ["$per_day_frequency_display", "$totalAdsViews"]},
                        ]
                    }
                }
            },
            {
                $lookup: {
                    from: 'services',
                    let: { business_profile_service: '$business_profile_service' },
                    pipeline: [
                        {
                            $match: {
                                $expr: {
                                    $eq: ['$_id', '$$business_profile_service']
                                }
                            }
                        },
                        {
                            $project: {
                                name: 1,
                                address: 1,
                                position: 1,
                                description: 1
                            }
                        }
                    ],
                    as: 'business_profile'
                }
            },
            {
                $unwind: { path: '$business_profile', preserveNullAndEmptyArrays: true }
            },
            {
                $project: {
                    uid: 1,
                    banner_images: 1,
                    coupon_code: 1,
                    business_profile: 1,
                    userViews: 1
                }
            }
        ]);
        if (ads?.length === 0) {
            throw new AppError(HttpStatusCode.NotFound, 'Not found', `Ads not found`);
        }
        // Step 2: Randomly select an ad from the list
        const randomIndex = Math.floor(Math.random() * ads.length);
        const selectedAd = ads[randomIndex];
        await UserAdsTrack.create({
            user: user?._id,
            ads: selectedAd?._id
        });
        return selectedAd;
    }

    static async getSingleDetails(query: any) {
        const data = await AdService.aggregate([
            {
                $match: {
                    _id: new mongoose.Types.ObjectId(query?._id as string)
                }
            },
            {
                $project: {
                    __v: 0
                }
            }
        ]);
        return query?._id ? data[0] : data;
    }

    static async postAdService(body: IAdService) {
        if (body?.coupon_code) {
            const isCodeExist = await AdService.findOne({
                coupon_code: body?.coupon_code,
                business_user: new mongoose.Types.ObjectId(body?.business_user)
            });
            if (isCodeExist) {
                throw new AppError(
                    httpStatus.BAD_REQUEST,
                    'Request failed',
                    `Your provider coupon code(${body?.coupon_code}) already exist!`
                );
            }
        }
        let data;
        if (body?._id) {
            data = await AdService.findByIdAndUpdate(body._id, { ...body, uid: undefined }, { new: true }).lean();
        } else {
            const uid = await generateUid(`AD-`, AdService, 4);
            data = await AdService.create({ ...body, uid, is_deleted: false });
        }
        return data;
    }

    static async deleteAdServiceFromDB(adId: string | Types.ObjectId) {
        const data = await AdService.findById(adId).lean();
        if (!data) {
            throw new AppError(
                httpStatus.NOT_FOUND,
                'Request failed',
                'Ad service not found!'
            );
        }
        const result = await AdService.findByIdAndUpdate(adId, { is_deleted: true }, { new: true }).lean();
        return result;
    }
}