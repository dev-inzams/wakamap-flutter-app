import { catchAsync } from '../../utils/catchAsync';
import OTP from '../otp/otp.model';
import { generateOTP } from '../otp/otp.utils';
import sendResponse from '../../utils/sendResponse';
import httpStatus from 'http-status';
import config from '../../config';
import AppError from '../../errors/AppError';
import bcrypt from 'bcrypt'
import { User } from './user.model';
import { createToken, validEmailCheck } from './user.utils';
import { notificationEmitter } from '../../services/notification.service';
import dayjs from 'dayjs';
import { OTPService } from '../otp/otp.service';
import { SettingService } from '../setting/setting.service';
import Config from '../../config';
import { sendUserEmailGeneral } from '../../utils/sendEmail';
import { sendTwilioSMS } from '../../utils/sms';
import { HttpStatusCode } from 'axios';
import { UserService } from './user.service';
import mongoose from 'mongoose';
import { getLatLngAndAddressFromPlaceCode, getPlaceCode } from '../../utils/place_code';

export class UserController {
    static createUser = catchAsync(async (req, res) => {
        const { body } = req;
        const setting = await SettingService.getSettingsBySelect("otp_verification_type");
        let otp, user = null;
        if (setting.otp_verification_type === 'email') {
            otp = await OTPService.findOtpByEmail({ email: body.email, otp: body.otp, action: 'signup', errorMsg: false });
            user = await UserService.findUserByEmail(body.email, false);
        } else {
            otp = await OTPService.findOtpByPhone({ phone: body.phone, otp: body.otp, action: 'signup', errorMsg: false });
            user = await UserService.findUserByPhoneNumber(body.phone, false);
        }
        if (!otp) {
            throw new AppError(400, 'Failed to verify OTP', 'Invalid or expired the OTP!');
        }
        // check 3 min expiration time
        const startTime = dayjs(otp.createdAt);
        const endTime = dayjs(Date.now());
        const expireTimesInMinute = endTime.diff(startTime, 'minute');
        if (expireTimesInMinute >= 3) {
            throw new AppError(400, 'Invalid request', 'OTP expired! Please try again.');
        }
        if (otp && otp?.attempts > 0 && body.otp === otp?.code) {
            if (user) {
                throw new AppError(
                    409,
                    'Failed to create account',
                    'User already exists with this email or phone number!'
                );
            }
            if(body?.role === "admin") {
                throw new AppError(400, 'Request failed', 'Invalid role!');
            }
            body.is_verified = true;
            const hashedPassword = await bcrypt.hash(body?.password, 10);
            const newUser = await User.create(
                {
                    ...body,
                    password: hashedPassword,
                    status: 'approved'
                }
            );
            const tokenPayload = {
                _id: newUser._id,
                name: newUser.name,
                email: newUser.email,
                phone: newUser.phone,
                role: newUser.role
            };
            const accessToken = createToken(
                tokenPayload,
                config.jwt_access_secret as string,
                config.jwt_access_expires_in as string
            );
            sendResponse(res, {
                statusCode: httpStatus.CREATED,
                success: true,
                message: 'Registration successful',
                data: { accessToken }
            });
            return;
        }
        if (otp) {
            otp.attempts -= 1;
            await otp.save();
        }
        throw new AppError(HttpStatusCode.BadRequest, 'Request Failed', 'Invalid OTP! Please try again.');
    });

    static sendOTP = catchAsync(async (req, res) => {
        const { identifier, action } = req.body;
        const validationResult = validEmailCheck(identifier?.trim());
        const setting = await SettingService.getSettingsBySelect("otp_verification_type");
        if (!validationResult.success && setting.otp_verification_type === 'email') {
            throw new AppError(400, 'Request Failed', 'Invalid email address');
        }
        let user = null;
        if (setting?.otp_verification_type === 'email') {
            user = await UserService.findUserByEmail(identifier, false);
        } else {
            user = await UserService.findUserByPhoneNumber(identifier, false);
        }
        if (user) {
            throw new AppError(400, 'Request Failed', 'User already exists with this email or phone number!');
        }
        const otpPayload = {
            email: validationResult.success ? identifier?.toLowerCase().trim() : undefined,
            phone: validationResult.success ? undefined : identifier?.trim(),
            action: action
        }
        const isAlreadySend = await OTPService.findOneByPayQuery(otpPayload, false);
        if (isAlreadySend) {
            throw new AppError(400, 'Invalid request', 'OTP already sent! Please try after 3 minutes.');
        }
        const otp = generateOTP(6);
        const settings = await SettingService.getSettings();
        if(settings.otp_verification_type === 'email') {
            const data = {
                email: identifier?.toLowerCase().trim() as string,
                subject: `${Config.website_name ? Config.website_name+": " : ''}OTP verification code`,
                message: `<h3>Your verification OTP code is: </h3>
                       <div style="background-color: azure; margin: 01px 0px; padding: 5px">
                           <h3 style="margin-left: 5px; letter-spacing: 3px;">
                            ${otp}
                            </h3>
                       </div>
                       <h3>For any kind of help, please contact our support team.</h3>
                       Sincerely,
                       <br/>
                       ${config.website_name} | Contact No. ${settings?.phone}
                    `,
            }
            await sendUserEmailGeneral(data)
            await OTP.create({
                email: identifier?.toLowerCase().trim(),
                code: otp,
                action: action
            })
        } else {
            const smsData = {
                to: identifier?.trim(), // with country code (+)
                body: `${Config.website_name ? Config.website_name+": " : ''}Your verification OTP code is: ${otp}`
            }
            await sendTwilioSMS(smsData);
            await OTP.create({
                phone: identifier,
                code: otp,
                action: action
            })
        }
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `The verification OTP was sent to your ${validationResult.success ? 'email address.' : 'phone number.'}`,
            data: { type: validationResult.success ? 'email' : 'phone', identifier: identifier.trim() }
        })
    });

    static checkUserIdentifier = catchAsync(async (req, res) => {
        const { body } = req;
        if (!body?.identifier) {
            throw new AppError(
                400,
                'Bad Request',
                'Identifier is missing!',
            );
        }
        const validationResult = validEmailCheck(body.identifier);
        let user: any = null;
        if (validationResult.success) {
            user = await User.findOne({ email: body.identifier.toLowerCase().trim() }).lean();
        } else {
            user = await User.findOne({ phone: body.identifier.trim() }).lean();
        }
        if (!user?._id) {
            throw new AppError(
                httpStatus.NOT_FOUND,
                'Failed to retrieve data',
                'User not found !'
            );
        }
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `OTP sent successfully!`,
            data: {
                _id: user._id,
                name: user.name,
                email: user.email,
                phone: user.phone,
                role: user.role,
                status: user.status,
            }
        })
    });

    static login = catchAsync(async (req, res) => {
        const { fcm_token, identifier, password } = req.body;
        if (!identifier || !password) {
            throw new AppError(
                400,
                'Bad Request',
                'Identifier or password is missing!',
            );
        }
        const validationResult = validEmailCheck(identifier);
        let user: any = null;
        if (validationResult.success) {
            user = await User.findOne(
                { email: identifier.toLowerCase().trim() }
            ).lean();
        } else {
            user = await User.findOne(
                { phone: identifier.trim() },
            ).lean();
        }
        if (!user?._id) {
            throw new AppError(
                httpStatus.NOT_FOUND,
                'Failed to retrieve data',
                'User not found !'
            );
        }
        if (user?.isDeleted === true) {
            throw new AppError(
                httpStatus.NOT_FOUND,
                "Failed to login",
                "User does not exists!"
            )
        }
        const isPasswordMatched = await bcrypt.compare(password as string, user.password)
        if (!isPasswordMatched) {
            throw new AppError(
                httpStatus.BAD_REQUEST,
                "Bad request",
                "Invalid login credentials !"
            )
        }
        const tokenPayload = {
            _id: user._id,
            role: user.role,
            email: user.email,
            phone: user.phone,
            name: user.name
        }
        const accessToken = createToken(
            tokenPayload,
            config.jwt_access_secret as string,
            config.jwt_access_expires_in as string
        )
        const refreshToken = createToken(
            tokenPayload,
            config.jwt_refresh_secret as string,
            config.jwt_refresh_expires_in as string
        )
        // fcm token add or update
        if(fcm_token) {
            const user_fcm_token = [...user?.fcm_token || []];
            if(user_fcm_token?.length >= 1) {
                user_fcm_token.shift();
                user_fcm_token.push(fcm_token);
                await User.findByIdAndUpdate(user?._id, {$set: {fcm_token: user_fcm_token}})
            } else {
                await User.findByIdAndUpdate(user?._id, {$addToSet: {fcm_token: fcm_token}})
            }
        }
        notificationEmitter.emit("login_notification", {userId: user?._id})
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `Login was successful!`,
            data: {
                user: {
                    _id: user?._id,
                    name: user?.name,
                    email: user?.email,
                    phone: user?.phone,
                    role: user?.role,
                },
                accessToken,
                refreshToken,
            }
        })
    });

    static verifyOTP = catchAsync(async (req, res) => {
        const { identifier, action, otp_code } = req.body;
        const setting = await SettingService.getSettingsBySelect("otp_verification_type");
        let otp, user = null;
        const validationResult = validEmailCheck(identifier?.trim());
        if (!validationResult.success && setting.otp_verification_type === 'email') {
            throw new AppError(400, 'Request Failed', 'Invalid email address');
        }
        if (setting.otp_verification_type === 'email') {
            otp = await OTPService.findOtpByEmail({ email: identifier, otp: otp_code, action });
            user = await UserService.findUserByEmail(identifier);
        } else {
            otp = await OTPService.findOtpByPhone({ phone: identifier, otp: otp_code, action });
            user = await UserService.findUserByPhoneNumber(identifier);
        }
        if (!otp) {
            throw new AppError(400, 'Failed to verify OTP', 'Invalid or expired the OTP!');
        }
        // check 3 min expiration time
        const startTime = dayjs(otp.createdAt)
        const endTime = dayjs(Date.now())
        const expireTimesInMinute = endTime.diff(startTime, "minute");
        if (expireTimesInMinute >= 3) {
            throw new AppError(400, 'Invalid request', 'OTP expired! Please try again.');
        }
        if (otp && otp?.attempts > 0 && otp_code === otp?.code) {
            const tokenPayload = {
                _id: user._id,
                name: user.name,
                email: user.email,
                phone: user.phone,
                role: user.role
            };
            const accessToken = createToken(
                tokenPayload,
                config.jwt_access_secret as string,
                config.jwt_access_expires_in as string
            )
            sendResponse(res, {
                statusCode: httpStatus.OK,
                success: true,
                message: `OTP verified Successfully`,
                data: {
                    phone: validationResult.success ? undefined : identifier,
                    email: validationResult.success ? identifier : undefined,
                    accessToken
                }
            })
            return;
        }
        if (otp) {
            otp.attempts -= 1
            await otp.save()
        }
        throw new AppError(HttpStatusCode.BadRequest, 'Request Failed', 'Invalid OTP! Please try again.');
    });

    static passwordUpdate = catchAsync(async (req, res) => {
        const { body } = req;
        const { user } = res.locals;
        if(!body?.password) {
            throw new AppError(400, 'Invalid request', 'Password is required!');
        }
        const hashedPassword = await bcrypt.hash(body?.password, 10);
        await User.updateOne(
            {
                _id: user?._id,
            },
            {
                $set: {
                    password: hashedPassword
                }
            }
        );
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `Password updated successfully!`,
            data: undefined
        })
    });

    static profile = catchAsync(async (req, res) => {
        const { _id } = res.locals.user;
        const user = await User.findById(_id).select("-password -fcm_token -is_deleted -location -__v").lean();
        if (!user) {
            throw new AppError(404, "User not found", "User not found!");
        }
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `Data fetched successfully!`,
            data: {
                ...user
            }
        })
    });

    static userprofileById = catchAsync(async (req, res) => {
        const { _id } = req.query;
        const user = await User.findById(_id).select("-password -fcm_token -is_deleted -location -__v").lean();
        if (!user) {
            throw new AppError(404, "User not found", "User not found!");
        }
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `Data fetched successfully!`,
            data: {
                ...user
            }
        })
    });

    static businessUserListAdminPanel = catchAsync(async (req, res) => {
        const { query } = req;
        const user = await UserService.getBusinessUserListForAdmin(query)
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `Data fetched successfully!`,
            data: user
        })
    });

    static userListAdminPanel = catchAsync(async (req, res) => {
        const { query } = req;
        const user = await UserService.getUserListForAdmin(query)
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `Data fetched successfully!`,
            data: user
        })
    });

    static businessUserUpdateAdminPanel = catchAsync(async (req, res) => {
        const { body } = req;
        if(!body?._id) {
            throw new AppError(400, 'Invalid request', 'User id is required!');
        }
        const query = {_id: new mongoose.Types.ObjectId(body._id as string)};
        const updateDocument = {
            $set: {
                ...body,
                _id: undefined,
                role: undefined,
                password: undefined,
                is_verified: undefined,
                is_deleted: undefined,
            }
        }
        const user = await UserService.updateUserProfile({ query, updateDocument })
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `Updated successfully!`,
            data: undefined
        })
    });

    static userProfileUpdate = catchAsync(async (req, res) => {
        const { _id } = res.locals.user;
        const { body } = req;
        const updateQuery = { _id };
        const updateDocument = {
            $set: {
                ...body,
                _id: undefined,
                role: undefined,
                password: undefined,
                is_verified: undefined,
                status: res?.locals?.user?.role === "admin" ? undefined : "pending",
            }
        }
        const user = await UserService.updateUserProfile({query: updateQuery, updateDocument});
        sendResponse(res, {
            statusCode: httpStatus.CREATED,
            success: true,
            message: 'Data updated successfully',
            data: {
                ...user,
                password: undefined,
                __v: undefined,
                is_deleted: undefined,
                fcm_token: undefined,
            }
        });
    })

    static userProfileDelete = catchAsync(async (req, res) => {
        const { query } = req;
        if(!query._id) {
            throw new AppError(404, 'Request failed', 'User id not found!');
        }
        await UserService.deleteUserFromDB(query._id as string);
        sendResponse(res, {
            statusCode: httpStatus.CREATED,
            success: true,
            message: 'Account deleted successfully',
            data: undefined
        });
    })

    static forgetPasswordOTPSend = catchAsync(async (req, res) => {
        const { identifier, action } = req.body;
        const validationResult = validEmailCheck(identifier?.trim());
        const setting = await SettingService.getSettingsBySelect("otp_verification_type");
        if (!validationResult.success && setting.otp_verification_type === 'email') {
            throw new AppError(400, 'Request Failed', 'Invalid email address');
        }
        if (validationResult.success) {
            await UserService.findUserByEmail(identifier);
        } else {
            await UserService.findUserByPhoneNumber(identifier);
        }
        const actions = ['signup'];
        if (actions?.includes(action)) {
            throw new AppError(400, 'Request Failed', 'Invalid action type!');
        }
        const otpPayload = {
            email: validationResult.success ? identifier?.toLowerCase().trim() : undefined,
            phone: validationResult.success ? undefined : identifier?.trim(),
            action: action
        }
        const isAlreadySend = await OTPService.findOneByPayQuery(otpPayload, false);
        if (isAlreadySend) {
            throw new AppError(400, 'Invalid request', 'OTP already sent! Please try after 3 minutes.');
        }
        const otp = generateOTP(6);
        const settings = await SettingService.getSettings();
        if(settings.otp_verification_type === 'email') {
            const data = {
                email: identifier?.toLowerCase().trim() as string,
                subject: `${Config.website_name ? Config.website_name+": " : ''}OTP verification code`,
                message: `<h3>Your verification OTP code is: </h3>
                       <div style="background-color: azure; margin: 01px 0px; padding: 5px">
                           <h3 style="margin-left: 5px; letter-spacing: 3px;">
                            ${otp}
                            </h3>
                       </div>
                       <h3>For any kind of help, please contact our support team.</h3>
                       Sincerely,
                       <br/>
                       ${config.website_name} | Contact No. ${settings?.phone}
                    `,
            }
            await sendUserEmailGeneral(data)
            await OTP.create({
                email: identifier?.toLowerCase().trim(),
                code: otp,
                action: action
            })
        } else {
            const smsData = {
                to: identifier?.trim(), // with country code (+)
                body: `${Config.website_name ? Config.website_name+": " : ''}Your verification OTP code is: ${otp}`
            }
            await sendTwilioSMS(smsData);
            await OTP.create({
                phone: identifier,
                code: otp,
                action: action
            })
        }
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: `The verification OTP was sent to your ${validationResult.success ? 'email address.' : 'phone number.'}`,
            data: { type: validationResult.success ? 'email' : 'phone', identifier: identifier.trim() }
        })
    })

    static generatePlaceCodeFromLatLng = catchAsync(async (req, res) => {
        const { body } = req;
        if (!body?.location?.lat || !body?.location?.lng) {
            throw new AppError(400, 'Request Failed', `Location's lat & lng required`);
        }
        const lat = body?.location?.lat;
        const lng = body?.location?.lng;
        const placeCode = await getPlaceCode(lat, lng);
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Place code generated successfully',
            data: { placeCode }
        });
    })

    static decodePlaceCodeToLatLng = catchAsync(async (req, res) => {
        const { body } = req;
        if (!body?.placeCode) {
            throw new AppError(400, 'Request Failed', 'Place code is required!');
        }
        const locationDetails = await getLatLngAndAddressFromPlaceCode(body?.placeCode);
        sendResponse(res, {
            statusCode: httpStatus.OK,
            success: true,
            message: 'Place code decoded successfully',
            data: locationDetails
        });
    })
}
