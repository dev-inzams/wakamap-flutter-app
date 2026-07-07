import { model, Schema } from "mongoose";
import mongooseAggregatePaginate from "mongoose-aggregate-paginate-v2";
import { TFaq } from "./faq.interface";

const schema = new Schema<TFaq>(
    {
        title: {
            type: String,
            required: true,
        },
        description: {
            type: String,
            required: true,
        },
        for: {
            type: String,
            enum: {
                values: ["user", "driver"],
                message: '{VALUE} is not valid',
            },
            required: true
        },
    },
    {
        timestamps: true
    }
)

schema.plugin(mongooseAggregatePaginate)
const Faq = model<TFaq>('faq', schema)
export default Faq