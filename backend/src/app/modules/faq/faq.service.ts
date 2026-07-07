import { TFaq } from "./faq.interface";
import Faq from "./faq.model";

export class FaqService{
    async createFaqIntoDB(payload: TFaq){
        delete payload._id;
        const faq = await Faq.create({...payload});
        return faq;
    };

    async updateFaqIntoDB(payload: Partial<TFaq>){
        const updatedType = await Faq.findByIdAndUpdate(payload?._id, {...payload}, {new: true});
        return updatedType;
    };

    async getFaqListFromDB(query: Record<string, string>){
        const faq = await Faq.aggregate([
            ...(query?.for ? [
                {
                    $match: { for: query?.for },
                },
            ] : []),
            {
                $project: {
                    __v: 0
                }
            },
            { $sort: { createdAt: -1}}
        ]);
        return faq;
    };

    async deleteFaqFromDB(query: Record<string, string>){
        await Faq.findByIdAndDelete(query._id);
    };
}