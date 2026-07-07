import httpStatus from "http-status";
import { catchAsync } from "../../utils/catchAsync";
import sendResponse from "../../utils/sendResponse";
import { ContactUsService } from "./contact-us.service";

const contactUsService = new ContactUsService();

export const submitContactUs = catchAsync(async (req, res) => {
    const { body } = req;
    const result = await contactUsService.submitContactUsIntoDB(body);

    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Contact us form submitted successfully',
        data: result
    });
});

export const getContactUsList = catchAsync(async (req, res) => {
    const { query } = req;
    const result = await contactUsService.getContactUsListFromDB(query as Record<string, string>);
    
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Contact us data retrieved successfully!',
        data: result
    });
});

export const viewContactUs = catchAsync(async (req, res) => {
    const { query } = req;
    const result = await contactUsService.getContactUsByIdFromDB(query as Record<string, string>);
    
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Contact us details retrieved successfully!',
        data: result
    });
});

export const deleteContactUs = catchAsync(async (req, res) => {
    const { query } = req;
    await contactUsService.deleteContactUsFromDB(query as Record<string, string>);
    
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Contact us record deleted successfully!',
        data: null
    });
});
