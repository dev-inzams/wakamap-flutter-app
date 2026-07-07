import { model, Schema } from "mongoose";
import mongooseAggregatePaginate from "mongoose-aggregate-paginate-v2";
import { IAdsTrack } from './ad.service.interface';

const schema = new Schema<IAdsTrack>(
    {
        user: {
            type: Schema.Types.ObjectId,
            ref: "user",
        },
        ads: {
            type: Schema.Types.ObjectId,
            ref: "ad_service",
        },
        date_time: { type: Date, default: Date.now() },
    },
)

schema.plugin(mongooseAggregatePaginate)
const UserAdsTrack = model<IAdsTrack>('user_ads_track', schema);
export default UserAdsTrack;