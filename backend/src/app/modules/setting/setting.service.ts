import { TSetting } from "./setting.interface";
import Settings from "./setting.model";
import AppError from '../../errors/AppError';
import { User } from '../user/user.model';
import AdService from '../ad-service/ad.service.model';
import Service from '../service/service.model';


export class SettingService {
    public static async postSettings(payload: Partial<TSetting>) {
        await Settings.findOneAndUpdate({}, payload, {upsert: true})
    };

    public static async getSiteSettings(query: Record<string, any>) {
        const settings = await Settings.aggregate([
            {
                $project: {
                    _id: 1,
                    site_name: 1,
                    email: 1,
                    phone: 1,
                    otp_verification_type: 1,
                    logo: 1,
                    footer: 1,
                    description: 1,
                    currency_symbol: 1,
                    currency_code: 1,
                    address: 1,
                }
            }
        ]) as TSetting[];
        if (settings.length === 0) {
            throw new AppError(404, 'Request failed', 'Settings not found!');
        }
        return settings[0];
    };

    public static async getSettings() {
        const settings: TSetting = await Settings.findOne().lean();
        return settings;
    };

    public static async getAdminDashboard() {
        const users: TSetting = await User.countDocuments({ role: 'user', is_deleted: false });
        const business: TSetting = await User.countDocuments({ role: 'business', is_deleted: false });
        const ads: TSetting = await AdService.countDocuments({ status: 'approved', is_deleted: false });
        // const revenue: TSetting = await User.countDocuments({ role: 'user' });
        return {
            users,
            business,
            ads,
            revenue: 1024
        };
    };

    public static async getBusinessUserDashboard(user: any) {
        const business: TSetting = await Service.countDocuments({ business_user: user?._id, is_deleted: false });
        const ads: TSetting = await AdService.countDocuments({ business_user: user?._id, is_deleted: false });
        const active_ads: TSetting = await AdService.countDocuments({ business_user: user?._id, status: 'approved', is_deleted: false });
        // const revenue: TSetting = await User.countDocuments({ role: 'user' });
        return {
            business,
            ads,
            active_ads,
            total_cost: 1024
        };
    };

    public static async getSettingsBySelect(selects: string) {
        const settings = await Settings.findOne({}).select(selects).lean();
        if (!settings) {
            throw new AppError(
                404,
                "Request failed",
                "Setting data not found!"
            )
        }
        return settings;
    }
}