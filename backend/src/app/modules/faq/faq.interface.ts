import { Types } from 'mongoose';

export type TFaq = {
    _id?: Types.ObjectId;
    title: string;
    description: string;
    for: 'user' | 'driver';
};