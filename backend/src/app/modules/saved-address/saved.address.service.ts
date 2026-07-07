import { Response } from "express";
import { TSavedAddress } from "./saved.address.interface";
import SavedAddress from "./saved.address.model";
import AppError from "../../errors/AppError";
import httpStatus from "http-status";

export class SavedAddressServices{

    async createSavedAddressIntoDB(payload: TSavedAddress, res: Response){
        const {user} = res.locals;
        const savedAddress = await SavedAddress.create({...payload, user: user?._id}, );
        return savedAddress;
    };

    async updateSavedAddressIntoDB(payload: TSavedAddress){
        if(!payload._id) {
            throw new AppError(
                httpStatus.BAD_REQUEST,
                'Bad Request',
                'Save address _id is required!',
            );
        }
        const savedAddress = await SavedAddress.findByIdAndUpdate(
            payload._id, 
            {...payload}, 
            {new: true}
        );
        return savedAddress;
    };

    async getSavedAddressListFromDB(query: Record<string, unknown>,res: Response){
        const {user} = res.locals;
        if(query?._id){
            const savedAddress = await SavedAddress.findById(query?._id);
            return savedAddress;
        }
        const savedAddress = await SavedAddress.find({user: user?._id}).lean();
        return savedAddress;
    };

    async deleteSavedAddressIntoDB(query: Record<string, unknown>,res: Response){
        const {user} = res.locals;
        if(!query?._id) {
            throw new AppError(
                httpStatus.BAD_REQUEST,
                'Bad Request',
                'Save address _id is required!',
            );
        }
        const find = await SavedAddress.findOne({_id: query?._id, user: user?._id}).lean();
        if(!find) {
            throw new AppError(
                httpStatus.NOT_FOUND,
                'Request failed',
                'Saved Address not found!',
            );
        }
        await SavedAddress.deleteOne({_id: query?._id, user: user?._id}).lean();
    };

}