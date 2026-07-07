import Settings from '../modules/setting/setting.model';
import { Twilio } from 'twilio';

export const sendTwilioSMS = async ({ to, body }: {to: string, body: string}): Promise<void> => {
    const setting = await Settings.findOne({});
    const authToken = setting.sms.twilio_auth_token;
    const accountSid = setting.sms.twilio_account_sid;
    const client = new Twilio(accountSid, authToken);

    try {
        const message = await client.messages.create({
            body,
            to,
            from: setting.sms.twilio_sender_number
        });
        console.log(message);
    } catch (error: unknown) {
        console.log(error);
    }
}

export const sendSMS = (smsData: any) => {}