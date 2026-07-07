import { Types } from 'mongoose';

export type IServiceCategory = {
    _id?: Types.ObjectId;
    uid: string;
    name: string;
    image: string;
    description: string;
    status: boolean;
    is_deleted: boolean;
};
