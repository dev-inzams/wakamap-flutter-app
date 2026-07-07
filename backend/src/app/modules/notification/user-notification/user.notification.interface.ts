/* eslint-disable @typescript-eslint/no-explicit-any */
import { Types } from 'mongoose';

export type TUserNotification = {
    _id?: Types.ObjectId;
    user: Types.ObjectId;
    notification?: Types.ObjectId;
    title: string;
    message: string;
    is_read: boolean;
    is_delete: boolean;
    from: 'control_panel'|'system';
    type?: 'auth'|'general'|'billing';
};
