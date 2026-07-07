import httpStatus from 'http-status';
import { catchAsync } from '../../utils/catchAsync';
import sendResponse from '../../utils/sendResponse';
import { ServiceCategoryService } from './service.category.service';
import AppError from '../../errors/AppError';
import { HttpStatusCode } from 'axios';
import { checkIdValidOrNot } from '../../utils/helpers';

export class ServiceCategoryController {
    static postData = catchAsync(async (req, res) => {
        const { body } = req;
        const data = await ServiceCategoryService.postCategory(body);
        if (!data) {
            throw new AppError(HttpStatusCode.NotFound, 'Request Failed', `Request Failed to ${body?._id ? 'update' : 'create'} business category!`);
        }
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `Business category ${body?._id ? 'updated' : 'created'} successfully`,
            data: data
        });
    });

    static getListAdmin = catchAsync(async (req, res) => {
        const { query } = req;
        const specialists = await ServiceCategoryService.getCategoryForAdminFromDB(query);
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Data fetched Successfully',
            data: specialists
        });
    });

    static getListWithoutPaginate = catchAsync(async (req, res) => {
        const { query } = req;
        const categories = await ServiceCategoryService.getCategoryDataWithoutPaginate(query);
        // if((Array.isArray(hospitals) && hospitals.length === 0) || (!Array.isArray(hospitals) && !hospitals)) {
        //     throw new AppError(HttpStatusCode.NotFound, 'Request Failed', 'No data found!');
        // }
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Data fetched Successfully',
            data: categories
        });
    });

    static deleteData = catchAsync(async (req, res) => {
        const { query } = req;
        checkIdValidOrNot(query?._id as string);
        if(!query?._id) {
            throw new AppError(HttpStatusCode.BadRequest, 'Request Failed', 'Please provide valid _id!');
        }
        await ServiceCategoryService.deleteCategoryFromDB(query?._id as string);
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Data deleted Successfully',
            data: undefined
        });
    });
}