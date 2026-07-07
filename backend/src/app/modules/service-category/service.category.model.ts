import { model, Schema } from "mongoose";
import { IServiceCategory } from './service.category.interface';
import mongooseAggregatePaginate from "mongoose-aggregate-paginate-v2";

const schema = new Schema<IServiceCategory>(
    {
        uid: {
            type: String,
            required: true,
            unique: true,
        },
        name: {
            type: String,
            required: true,
            unique: true,
        },
        image: String,
        description: String,
        status: {
            type: Boolean,
            default: true
        },
        is_deleted: {
            type: Boolean,
            default: false
        }
    },
    {
        timestamps: true,
    }
)

schema.plugin(mongooseAggregatePaginate)
const ServiceCategory = model<IServiceCategory>('service_category', schema);
export default ServiceCategory;