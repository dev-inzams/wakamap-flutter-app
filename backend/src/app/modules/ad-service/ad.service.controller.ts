import httpStatus from 'http-status';
import { catchAsync } from '../../utils/catchAsync';
import sendResponse from '../../utils/sendResponse';
import { AdServices } from './ad.service';
import AppError from '../../errors/AppError';
import { HttpStatusCode } from 'axios';
import { checkIdValidOrNot } from '../../utils/helpers';

export class AdServiceController {
    static postData = catchAsync(async (req, res) => {
        const { body } = req;
        const { user } = res.locals;
        if(user?.role === "business"){
            delete body.status;
            delete body.uid;
        }
        const data = await AdServices.postAdService(body);
        if (!data) {
            throw new AppError(HttpStatusCode.NotFound, 'Request Failed', `Request Failed to ${body?._id ? 'update' : 'create'} ad service!`);
        }
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `Ad service ${body?._id ? 'updated' : 'created'} successfully`,
            data: data
        });
    });

    static getListControlPanel = catchAsync(async (req, res) => {
        const { query } = req;
        const { user } = res.locals;
        const result = await AdServices.getListForControlPanelFromDB(query,user);
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Data fetched Successfully',
            data: result
        });
    });

    static getAdsForApp = catchAsync(async (req, res) => {
        const { user } = res.locals;
        const result = await AdServices.getAdsForUser(user);
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Ads fetched Successfully',
            data: result
        });
    });

    static getSingleData = catchAsync(async (req, res) => {
        const { query } = req;
        const result = await AdServices.getSingleDetails(query);
        // if((Array.isArray(hospitals) && hospitals.length === 0) || (!Array.isArray(hospitals) && !hospitals)) {
        //     throw new AppError(HttpStatusCode.NotFound, 'Request Failed', 'No data found!');
        // }
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Data fetched Successfully',
            data: result
        });
    });

    static deleteData = catchAsync(async (req, res) => {
        const { query } = req;
        checkIdValidOrNot(query?._id as string);
        if(!query?._id) {
            throw new AppError(HttpStatusCode.BadRequest, 'Request Failed', 'Please provide valid _id!');
        }
        await AdServices.deleteAdServiceFromDB(query?._id as string);
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Data deleted Successfully',
            data: undefined
        });
    });
}