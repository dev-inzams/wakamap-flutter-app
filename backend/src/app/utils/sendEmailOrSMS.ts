/* eslint-disable @typescript-eslint/no-explicit-any */
import { z } from 'zod';
import { sendUserEmailGeneral } from './sendEmail';
// import { formatPhoneNumber } from '../modules/otp/otp.utils';
import { sendSMS } from './sms';


export const sendEmailOrSMSToTheUser = async (payload: any) => {
    if (payload?.phone) {
        // const phoneNumber = formatPhoneNumber(payload?.phone);
        const phoneNumber = '';
        const smsData = {
            senders: [phoneNumber], // [number] and SMS must be in international format without 00 or symbol (+)
            body: payload?.sms_info?.body,
        };
        await sendSMS(smsData);
    } else if (payload?.email) {
        z.string().email().parse(payload?.email);
        const data = {
            email: payload?.email as string,
            subject: payload?.email_info?.subject,
            message: payload?.email_info?.message
        };
        await sendUserEmailGeneral(data);
    }
};

/*
    payload = {
        email: "",
        phone: "",
        email_info: {
            subject: "",
            message: "",
        },
        sms_info: {
            senders: [],
            body: "",
        }
    }
*/
