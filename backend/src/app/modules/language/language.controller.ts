/* eslint-disable @typescript-eslint/no-explicit-any */
import httpStatus from "http-status";
import { catchAsync } from "../../utils/catchAsync";
import sendResponse from "../../utils/sendResponse";
import { LanguageServices } from "./language.service";


const postLanguage = catchAsync(async (req, res) => {
    const { body } = req;
    const result = await LanguageServices.postLanguage(body)
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Language added successfully',
        data: result
    })
})

const patchLanguage = catchAsync(async (req, res) => {
    const { body } = req;
    const result = await LanguageServices.pathLanguage(body)
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Language updated successfully',
        data: result
    })
})

const getLanguage = catchAsync(async (req, res) => {
    const { query } = req;
    const result = await LanguageServices.getLanguage(query)
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Data retrieved Successfully',
        data: result
    })
})

const getAllLanguage = catchAsync(async (req, res) => {
    const { query } = req;
    const result: any = await LanguageServices.getAllLanguage(query)
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Data retrieved Successfully',
        data: result
    })
})

const getAllLanguageWithoutPagination = catchAsync(async (req, res) => {
    const result = await LanguageServices.getAllLanguageWithoutPagination()
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Data retrieved Successfully',
        data: result
    })
})

const getLanguageTranslator = catchAsync(async (req, res) => {
    const { query } = req;
    const result = await LanguageServices.getLanguageTranslator(query)
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Data retrieved Successfully',
        data: result
    })
})

const deleteLanguage = catchAsync(async (req, res) => {
    const { query } = req;
    await LanguageServices.deleteLanguage(query)
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Language deleted Successfully',
        data: null
    })
})


export const LanguageControllers = {
    postLanguage,
    patchLanguage,
    getLanguage,
    getAllLanguage,
    getLanguageTranslator,
    deleteLanguage,
    getAllLanguageWithoutPagination
}