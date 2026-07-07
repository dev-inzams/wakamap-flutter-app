import { Types } from 'mongoose';

export type TContactUs = {
    _id?: Types.ObjectId;
    name: string;
    email: string;
    subject: string;
    phone: string;
    message: string;
    timestamp?: Date;
};
