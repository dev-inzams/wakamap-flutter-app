import { Schema, model } from "mongoose";
import aggregatePaginate from "mongoose-aggregate-paginate-v2";

const userSchema = new Schema(
    {
        name: {
            type: String,
            required: true,
        },
        email: {
            type: String,
            toLowerCase: true,
            trim: true,
        },
        image: String,
        phone: {
            type: String,
            trim: true,
        },
        password: String,
        role: {
            type: String,
            enum: {
                values: ['user','admin','business'],
                message: '{VALUE} is not a valid role'
            },
            required: true,
        },
        gender: {
            type: String,
            enum: {
                values: ['male', 'female', 'other'],
                message: '{VALUE} is not a valid gender'
            },
        },
        is_deleted: {
            type: Boolean,
            default: false,
        },
        is_verified: {
            type: Boolean,
            default: false,
        },
        status: {
            type: String,
            enum: {
                values: ['pending', 'approved', 'cancelled', 'suspended'],
                message: '{VALUE} is not a valid status'
            },
            default: 'pending'
        },
        current_address: String,
        position: {
            lat: Number,
            lng: Number,
        },
        location: {
            type: {
                type: String,
                enum: ['Point'],
            },
            coordinates: [Number],
        },
        fcm_token: [String],
        address: {
            present: String,
            permanent: String,
            zip_code: String,
            city: String,
            state: String,
            country: String,
        },
        social_links: {
            facebook: String,
            twitter: String,
            instagram: String,
            linkedin: String,
            youtube: String,
        }
    },
    {
        timestamps: true
    }
);

userSchema.plugin(aggregatePaginate);
export const User = model<any>('user', userSchema);