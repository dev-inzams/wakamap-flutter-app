import { catchAsync } from '../../utils/catchAsync';
import AppError from '../../errors/AppError';
import { HttpStatusCode } from 'axios';
import sendResponse from '../../utils/sendResponse';
import httpStatus from 'http-status';
import logger from '../../config/logger';

export class PaymentController {
    static oduwaGatewayCallBack = catchAsync(async (req, res) => {
        const { body } = req;
        console.log({body});
        logger.info("payment", {body})
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `Request successful`,
            data: undefined
        });
    });
}