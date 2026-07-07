import dotenv from 'dotenv';
import nodemailer from 'nodemailer';
import Settings from '../modules/setting/setting.model';
import { Resend } from "resend";
dotenv.config();

export const resend = new Resend("re_SE7PC4ic_MUT6oj6XyjuUEbah7ok6194E");

type TData = {
    email: string;
    subject: string;
    message: string;
}

export const sendUserEmailGeneral = async (data: TData) => {
    const settings = await Settings.findOne({}).select('email_config').lean();
    let transporter: any, from_email;

    if (settings?.email_config?.default === 'sendgrid') {
        from_email = settings?.email_config?.sendgrid?.sender_email
        const { data: res, error } = await resend.emails.send({
            from: from_email,
            to: data.email,
            subject:  data.subject,
            html: data.message,
        });
        return { res, error };

    } else if (settings?.email_config?.default === 'gmail') {
        transporter = nodemailer.createTransport({
            secure: false,
            service: settings?.email_config?.gmail?.service_provider,
            auth: {
                user: settings?.email_config?.gmail?.auth_email,
                pass: settings?.email_config?.gmail?.password,
            },
        });
        from_email = settings?.email_config?.gmail?.auth_email
        return await transporter.sendMail({
            from: from_email,                // sender address
            to: data.email,                             // list of receivers
            subject: data.subject,              // Subject line
            html: data.message,   // html body
        })
    }
};
