/* eslint-disable @typescript-eslint/no-explicit-any */
import { Types } from 'mongoose';

export type TNotification = {
    _id?: Types.ObjectId;
    title: string;
    message: string;
    is_delete: boolean;
};
