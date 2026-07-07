import { model, Schema } from "mongoose";
import { IAdService } from './ad.service.interface';
import mongooseAggregatePaginate from "mongoose-aggregate-paginate-v2";

const schema = new Schema<IAdService>(
    {
        uid: {
            type: String,
            required: true,
            unique: true,
        },
        business_user: {
            type: Schema.Types.ObjectId,
            ref: "user",
        },
        business_profile_service: {
            type: Schema.Types.ObjectId,
            ref: 'service',
        },
        banner_images: [String],
        time_range: {
            start: Date,
            end: Date,
        },
        per_day_frequency_display: {
            type: Number,
            min: 0
        },
        coupon_code: {
            type: String,
            required: true,
            maxlength: 100,
        },
        status: {
            type: String,
            enum: {
                values: ['pending', 'approved', 'cancelled', 'suspended'],
                message: '{VALUE} is not a valid status'
            },
            default: 'pending'
        },
        is_deleted: {
            type: Boolean,
            default: false
        },
        budget: {
            type: Number,
            min: 0,
        }
    },
    {
        timestamps: true,
    }
)

schema.plugin(mongooseAggregatePaginate)
const AdService = model<IAdService>('ad_service', schema);
export default AdService;