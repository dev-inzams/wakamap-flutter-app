/* eslint-disable no-unused-expressions */
import httpStatus from "http-status";
import { TLanguage } from "./language.interface"
import Language from "./language.model";
import AppError from "../../errors/AppError";

const postLanguage = async (payload: TLanguage) => {
    await Language.create({ ...payload })
}

const pathLanguage = async (payload: Partial<TLanguage>) => {
    const find = await Language.findOne({ _id: payload._id })
    if (!find) {
        throw new AppError(
            httpStatus.NOT_FOUND,
            "Failed to retrieve data",
            "Language not found !"
        )
    }
    payload.name && (find.name = payload.name)
    payload.code && (find.code = payload.code)
    payload.flag && (find.flag = payload.flag)
    payload.translations && (find.translations = payload.translations)
    typeof payload.rtl === "boolean" && (find.rtl = payload.rtl)
    typeof payload.active === "boolean" && (find.active = payload.active)

    if (typeof payload.default !== 'undefined') {
        if (!!payload.default && !find.default) {
            await Language.updateMany({}, { default: false })
        } else {
            if (find.default && !payload.default) {
                throw new AppError(
                    400,
                    "Invalid input",
                    "At least one language must be default!"
                )
            }
        }
    }
    typeof payload.default === "boolean" && (find.default = payload.default)
    await find.save()
}

const getLanguage = async (query: Record<string, unknown>) => {
    const filter = {
        _id: query._id,
    }
    const data = await Language.findOne(filter, 'name code flag active rtl')
    if (!data) {
        throw new AppError(
            httpStatus.NOT_FOUND,
            "Failed to retrieve data",
            "Language not found !"
        )
    }
    return data;
}

const getAllLanguage = async (query: Record<string, unknown>) => {
    const data = await Language.paginate({}, {
        page: query.page || 1,
        limit: query.limit || 10,
        sort: { createdAt: -1 },
        select: "-translations"
    })
    return data
}

const getAllLanguageWithoutPagination = async () => {
    const data = await Language.find({}).lean();
    return data
}

const getLanguageTranslator = async (query: Record<string, unknown>) => {
    const data = await Language.findById(query._id).select('name code flag translations').lean();
    if (!data) {
        throw new AppError(
            httpStatus.NOT_FOUND,
            "Failed to retrieve data",
            "Language not found !"
        )
    }
    return data;
}

const deleteLanguage = async (query: Record<string, unknown>) => {
    const data = await Language.findOneAndDelete({ _id: query._id })
    if (!data) {
        throw new AppError(
            httpStatus.NOT_FOUND,
            "Failed to retrieve data",
            "Language not found !"
        )
    }
    return data;
}


export const LanguageServices = {
    postLanguage,
    pathLanguage,
    getLanguage,
    getAllLanguage,
    getLanguageTranslator,
    deleteLanguage,
    getAllLanguageWithoutPagination
}