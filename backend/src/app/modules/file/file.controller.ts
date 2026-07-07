/* eslint-disable @typescript-eslint/no-explicit-any */
import httpStatus from "http-status";
import { catchAsync } from "../../utils/catchAsync";
import sendResponse from "../../utils/sendResponse";
import { preSignedUrlAWS } from "../../utils/s3bucket";
import { FileService } from "./file.service";

const fileServices = new FileService();

const singleFileUpload = catchAsync(async (req, res) => {
    const { body, files } = req;
    const result = await fileServices.singleFileUpload(body, files)
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'File uploaded successfully',
        data: result
    })
})

const multipleFileUpload = catchAsync(async (req, res) => {
    const { body, files } = req;
    const result = await fileServices.multipleFileUpload(body, files)
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Files uploaded Successfully',
        data: result
    })
})

const removeFile = catchAsync(async (req, res) => {
    const { body } = req;
    await fileServices.fileRemoveFromAws(body)
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'File deleted Successfully',
        data: null
    })
})

const singlePrivateFileUpload = catchAsync(async (req, res) => {
    const { body, files } = req;
    const result = await fileServices.singlePrivateFileUpload(body, files)
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'File uploaded successfully',
        data: result
    })
})

const multiplePrivateFileUpload = catchAsync(async (req, res) => {
    const { body, files } = req;
    const result = await fileServices.multiplePrivateFileUpload(body, files)
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Files uploaded Successfully',
        data: result
    })
})

const privateFileView = catchAsync(async (req, res) => {
    const { body } = req;
    let fileUrl;
    const result: any = []; 
    if(body?.data && Array.isArray(body?.data) === false) {
        fileUrl = await preSignedUrlAWS(body?.data);
    } else if(body?.data && Array.isArray(body?.data) === true) {
        for (let i = 0; i < body?.data?.length; i++) {
            const file = body?.data[i];
            const url = await preSignedUrlAWS(file);
            result.push(url);
        }
    }
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: `${Array.isArray(body?.data) === true ? "Files": "File"} retrieved Successfully`,
        data: fileUrl || (result?.length > 0 ? result : undefined)
    })
})


export const FileControllers = {
    singleFileUpload,
    multipleFileUpload,
    removeFile,
    singlePrivateFileUpload,
    multiplePrivateFileUpload,
    privateFileView
}