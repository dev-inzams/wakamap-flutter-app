import { model, Schema } from "mongoose";
import { IService } from './service.interface';
import mongooseAggregatePaginate from "mongoose-aggregate-paginate-v2";

// business profile service -> hotel name etc
const schema = new Schema<IService>(
    {
        uid: {
            type: String,
            required: true,
            unique: true,
        },
        name: {
            type: String,
            required: true,
            maxlength: 5000
        },
        category: {
            type: Schema.Types.ObjectId,
            required: true,
            ref: 'service_category',
        },
        business_user: {
            type: Schema.Types.ObjectId,
            required: true,
            ref: 'user',
        },
        price: Number,
        images: [String],
        description: {
            type: String,
            maxlength: 1000,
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
        contacts: {
            website: String,
            email: String,
            phone: String,
        },
        address: {
            type: String,
            maxLength: 100
        },
        position: {
            lat: Number,
            lng: Number
        },
        location: {
            type: {
                type: String,
                enum: ['Point'],
                default: 'Point'
            },
            coordinates: {
                type: [Number],
            },
        }
    },
    {
        timestamps: true,
    }
)

schema.index({ "location": '2dsphere' });
schema.plugin(mongooseAggregatePaginate)

const Service = model<IService>('service', schema);
export default Service;