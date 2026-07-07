import httpStatus from 'http-status';
import { catchAsync } from '../../utils/catchAsync';
import sendResponse from '../../utils/sendResponse';
import { ServiceService } from './service.service';
import AppError from '../../errors/AppError';
import { HttpStatusCode } from 'axios';
import { checkIdValidOrNot } from '../../utils/helpers';

export class ServiceController {
    static postData = catchAsync(async (req, res) => {
        const { body } = req;
        const { user } = res.locals;
        if(user?.role === "business"){
            delete body.status;
            delete body.uid;
        }
        const data = await ServiceService.postService(body);
        if (!data) {
            throw new AppError(HttpStatusCode.NotFound, 'Request Failed', `Request Failed to ${body?._id ? 'update' : 'create'} the service!`);
        }
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `Service ${body?._id ? 'updated' : 'created'} successfully`,
            data: data
        });
    });

    static getListController = catchAsync(async (req, res) => {
        const { query } = req;
        const { user } = res.locals;
        const specialists = await ServiceService.getServicesForControllerFromDB(query,user);
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Data fetched Successfully',
            data: specialists
        });
    });

    static getServiceList = catchAsync(async (req, res) => {
        const { query } = req;
        const categories = await ServiceService.getServicesDataList(query);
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

    static getServiceProfileList = catchAsync(async (req, res) => {
        const { query } = req;
        const { user } = res.locals;
        const categories = await ServiceService.getServicesProfileListFromDB(query,user);
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Data fetched Successfully',
            data: categories
        });
    });

    static deleteData = catchAsync(async (req, res) => {
        const { query } = req;
        if(!query?._id) {
            throw new AppError(HttpStatusCode.BadRequest, 'Request Failed', 'Please provide valid _id!');
        }
        checkIdValidOrNot(query?._id as string);
        await ServiceService.deleteServiceFromDB(query?._id as string);
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Data deleted Successfully',
            data: undefined
        });
    });
}