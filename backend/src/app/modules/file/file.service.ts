/* eslint-disable @typescript-eslint/no-explicit-any */
import httpStatus from "http-status"
import AppError from "../../errors/AppError"
import { s3DeleteFiles, s3PrivateUploadFile, s3PrivateUploadFiles, s3UploadFile, s3UploadFiles } from "../../utils/s3bucket"
import { mimetypes } from "./file.constant"

export class FileService{

    async singleFileUpload(body: any, files: any){
        if (!files?.file) {
            throw new AppError(
                httpStatus.BAD_REQUEST,
                "Bad request",
                "File is required!"
            )
        }
        if (mimetypes.includes(files?.file?.mimetype) === false) {
            throw new AppError(
                httpStatus.NOT_ACCEPTABLE,
                "Bad request",
                "Invalid file type!"
            )
        }
        const file_name = body.file_name || 'image';
        const file = await s3UploadFile(files.file, file_name)
        return {
            data: file,
        }
    }

    async multipleFileUpload(body: any, files: any){
        if (!files?.files) {
            throw new AppError(
                httpStatus.BAD_REQUEST,
                "Bad request",
                "File is required!"
            )
        }
        if (!Array.isArray(files?.files)) {
            files.files = [files.files]
        }
        if (files?.files?.length === 0) {
            throw new AppError(
                400,
                "Bad request",
                "At least one file is required!"
            )
        }
        const invalid = files?.files?.find((file: any) => !(mimetypes.includes(file?.mimetype)))
        if (invalid) {
            throw new AppError(
                httpStatus.NOT_ACCEPTABLE,
                "Bad request",
                "Invalid file type!"
            )
        }
        const file_name = body.file_name || 'image';
        const uploadedFiles = await s3UploadFiles(files?.files || [], file_name)
        return {
            data: uploadedFiles
        }
    }

    async fileRemoveFromAws(body: any){
        if (!body?.file) {
            throw new AppError(
                400,
                "Bad request",
                "File is required!"
            )
        }
        await s3DeleteFiles([body?.file])
    }


    /*
    Private files
    */
    async singlePrivateFileUpload(body: any, files: any){
        if (!files?.file) {
            throw new AppError(
                httpStatus.BAD_REQUEST,
                "Bad request",
                "File is required!"
            )
        }
        if (mimetypes.includes(files?.file?.mimetype) === false) {
            throw new AppError(
                httpStatus.NOT_ACCEPTABLE,
                "Bad request",
                "Invalid file type!"
            )
        }
        const file_name = body.file_name || 'image';
        const file = await s3PrivateUploadFile(files.file, file_name)
        return {
            data: file,
        }
    }

    async multiplePrivateFileUpload(body: any, files: any){
        if (!files?.files) {
            throw new AppError(
                httpStatus.BAD_REQUEST,
                "Bad request",
                "File is required!"
            )
        }
        if (!Array.isArray(files?.files)) {
            files.files = [files.files]
        }
        if (files?.files?.length === 0) {
            throw new AppError(
                400,
                "Bad request",
                "At least one file is required!"
            )
        }
        const invalid = files?.files?.find((file: any) => !(mimetypes.includes(file?.mimetype)))
        if (invalid) {
            throw new AppError(
                httpStatus.NOT_ACCEPTABLE,
                "Bad request",
                "Invalid file type!"
            )
        }
        const file_name = body.file_name || 'image';
        const uploadedFiles = await s3PrivateUploadFiles(files?.files || [], file_name)
        return {
            data: uploadedFiles
        }
    }

}
