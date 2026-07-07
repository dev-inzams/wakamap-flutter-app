import httpStatus from "http-status";
import { catchAsync } from "../../utils/catchAsync";
import sendResponse from "../../utils/sendResponse";
import { FaqService } from "./faq.service";

const faqServices = new FaqService();

export const createFaq = catchAsync(async (req, res) => {
    const { body } = req;
    const result = await faqServices.createFaqIntoDB(body);

    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Faq created successfully',
        data: result
    })
});

export const updateFaq = catchAsync(async (req, res) => {
    const { body } = req;
    const result = await faqServices.updateFaqIntoDB(body)
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Faq updated successfully!',
        data: result
    })
})

export const getFaqList= catchAsync(async (req, res) => {
    const { query } = req;
    const result = await faqServices.getFaqListFromDB(query as Record<string, string>)
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Data retrieved successfully!',
        data: result
    })
})

export const deleteFaq = catchAsync(async (req, res) => {
    const { query } = req;
    await faqServices.deleteFaqFromDB(query as Record<string, string>)
    sendResponse(res, {
        statusCode: httpStatus.OK,
        success: true,
        message: 'Faq deleted successfully!',
        data: null
    })
})