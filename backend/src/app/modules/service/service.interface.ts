import { Types } from 'mongoose';

export type IService = {
    _id?: Types.ObjectId;
    uid: string;
    name: string;
    images: string[];
    description: string;
    status: string;
    is_deleted: boolean;
    category: Types.ObjectId;
    business_user: Types.ObjectId;
    price: number;
    contacts?: {
        website?: string;
        email?: string;
        phone?: string;
    };
    address: string;
    position: {
        lat: number;
        lng: number;
    };
    location: {
        type: string;
        coordinates: number[];
    }
};
