import { model, Schema } from "mongoose";
import mongooseAggregatePaginate from "mongoose-aggregate-paginate-v2";
import { TNotification } from "./notification.interface";

const schema = new Schema<TNotification>(
    {
        title: {
            type: String,
            required: true
        },
        message: {
            type: String,
            required: true
        },
        is_delete: {
            type: Boolean,
            default: false
        },
    },
    {
        timestamps: true
    }
)

schema.plugin(mongooseAggregatePaginate)
const Notification = model<TNotification>('notification', schema)
export default Notification