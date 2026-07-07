import { TContactUs } from "./contact-us.interface";
import ContactUs from "./contact-us.model";

export class ContactUsService {
    async submitContactUsIntoDB(payload: TContactUs) {
        delete payload._id;
        // Convert timestamp string to Date if provided
        if (payload.timestamp) {
            payload.timestamp = new Date(payload.timestamp);
        }
        const contactUs = await ContactUs.create({ ...payload });
        return contactUs;
    }

    async getContactUsListFromDB(query: Record<string, string>) {
        // Build search filter
        const search: Record<string, unknown> = {};
        if (query?.search) {
            search.$or = [
                { name: { $regex: query.search, $options: 'i' } },
                { email: { $regex: query.search, $options: 'i' } },
                { subject: { $regex: query.search, $options: 'i' } },
                { phone: { $regex: query.search, $options: 'i' } },
                { message: { $regex: query.search, $options: 'i' } },
            ];
        }

        const data = ContactUs.aggregate([
            {
                $match: search
            },
            {
                $project: {
                    __v: 0
                }
            }
        ]);

        const options = {
            page: parseInt(query.page || '1'),
            limit: parseInt(query.size || '20'),
            sort: { createdAt: -1 }
        };

        const list = await ContactUs.aggregatePaginate(data, options);
        return list;
    }

    async getContactUsByIdFromDB(query: Record<string, string>) {
        if (!query._id) {
            throw new Error('ID is required');
        }
        const contactUs = await ContactUs.findById(query._id).select('-__v');
        return contactUs;
    }

    async deleteContactUsFromDB(query: Record<string, string>) {
        if (!query._id) {
            throw new Error('ID is required');
        }
        await ContactUs.findByIdAndDelete(query._id);
    }
}
