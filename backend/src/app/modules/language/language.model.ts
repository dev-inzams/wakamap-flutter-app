import { model, Schema } from "mongoose";
import { paginate } from "../../utils/mongoose";
import { TLanguage } from "./language.interface";


const schema = new Schema<TLanguage>(
    {
        name: {
            type: String,
            required: true,
            unique: true,
        },
        active: {
            type: Boolean,
            default: true
        },
        code: {
            type: String,
            required: true,
            unique: true,
        },
        rtl: {
            type: Boolean,
            default: false
        },
        flag: String,
        translations: Schema.Types.Mixed,
        default: {
            type: Boolean,
            default: false
        },
    },
    {
        timestamps: true,
        validateBeforeSave: false
    }
)

schema.plugin(paginate)

const Language = model<TLanguage>('language', schema);
export default Language;