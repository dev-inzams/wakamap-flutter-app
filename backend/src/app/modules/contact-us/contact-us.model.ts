import { model, Schema } from "mongoose";
import mongooseAggregatePaginate from "mongoose-aggregate-paginate-v2";
import { TContactUs } from "./contact-us.interface";

const schema = new Schema<TContactUs>(
    {
        name: {
            type: String,
            required: true,
        },
        email: {
            type: String,
            required: true,
        },
        subject: {
            type: String,
            required: true,
        },
        phone: {
            type: String,
            required: true,
        },
        message: {
            type: String,
            required: true,
        },
        timestamp: {
            type: Date,
            default: Date.now,
        },
    },
    {
        timestamps: true
    }
)

schema.plugin(mongooseAggregatePaginate)
const ContactUs = model<TContactUs>('contact-us', schema)
export default ContactUs
