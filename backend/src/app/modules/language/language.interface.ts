import { Types } from "mongoose";

export type TLanguage = {
    _id?: Types.ObjectId | undefined;
    name: string;
    code: string;
    active?: boolean;
    rtl: boolean;
    flag: string;
    translations?: [{ key: string, value: string}];
    default?: boolean;
}