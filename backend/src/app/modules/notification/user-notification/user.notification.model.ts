import { model, Schema } from "mongoose";
import mongooseAggregatePaginate from "mongoose-aggregate-paginate-v2";
import { TUserNotification } from "./user.notification.interface";

const schema = new Schema<TUserNotification>(
    {
        user: {
            type: Schema.Types.ObjectId,
            ref: 'user',
        },
        notification: {
            type: Schema.Types.ObjectId,
            ref: 'notification',
        },
        title: {
            type: String,
            required: true
        },
        message: {
            type: String,
            required: true
        },
        type: {
            type: String,
            enum: ['auth','general','billing'],
        },
        is_read: {
            type: Boolean,
            default: false
        },
        is_delete: {
            type: Boolean,
            default: false
        },
        from: {
            type: String,
            enum: ['control_panel','system'],
        }
    },
    {
        timestamps: true
    }
)

schema.plugin(mongooseAggregatePaginate)
const UserNotification = model<TUserNotification>('user_notification', schema)
export default UserNotification