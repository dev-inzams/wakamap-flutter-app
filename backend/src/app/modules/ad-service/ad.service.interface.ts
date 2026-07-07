import { Types } from 'mongoose';

export type IAdService = {
    _id?: Types.ObjectId;
    uid: string;
    business_user: Types.ObjectId;
    business_profile_service: Types.ObjectId;
    banner_images: string[];
    time_range: {
        start: Date;
        end: Date;
    };
    per_day_frequency_display: number;
    coupon_code: string;
    status: 'pending' | 'approved' | 'cancelled' | 'suspended';
    is_deleted: boolean;
    budget: number;
};


export type IAdsTrack = {
    _id?: Types.ObjectId;
    user: Types.ObjectId;
    ads: Types.ObjectId;
    date_time: Date;
};

