/* eslint-disable @typescript-eslint/no-explicit-any */
import config from '../config';
import emitter from '../utils/event.listeners';
import { sendPushNotification } from '../utils/push_notification';
import Config from '../config';
import { User } from '../modules/user/user.model';
import { notify } from '../../app';
import { UserNotificationService } from '../modules/notification/user-notification/user.notification.service';


emitter.on('login_notification', async (data: any) => {
    const { userId } = data;
    const user = await User.findById(userId).lean();
    const push_payload = {
        type: 'login_notification',
        payload: JSON.stringify({ userId, type: 'login_notification' })
    };
    for (let index = 0; index < user?.fcm_token?.length; index++) {
        await sendPushNotification({
            fcm_token: user?.fcm_token[index],
            title: Config.website_name as string,
            body: 'Login successful',
            payload: push_payload
        });
    }
});

emitter.on('driver_generic_push_notification', async (data: any) => {
    let { driver } = data;
    const { payload, message } = data;
    const push_payload = {
        type: 'driver_generic_push_notification',
        payload: JSON.stringify(payload)
    };
    if (typeof driver === 'string') {
        driver = await User.findById(driver).lean();
    }
    for (let index = 0; index < driver?.fcm_token?.length; index++) {
        await sendPushNotification({
            fcm_token: driver?.fcm_token[index],
            title: config?.website_name as string,
            body: message,
            payload: push_payload
        });
    }
});

emitter.on('user_generic_push_notification', async (data: any) => {
    let { user } = data;
    const { payload, message } = data;
    const push_payload = {
        type: 'user_generic_push_notification',
        payload: JSON.stringify(payload)
    };
    if (typeof user === 'string') {
        user = await User.findById(user).lean();
    }
    for (let index = 0; index < user?.fcm_token?.length; index++) {
        await sendPushNotification({
            fcm_token: user?.fcm_token[index],
            title: config?.website_name as string,
            body: message,
            payload: push_payload
        });
    }
});

emitter.on('sendBothPushAndNotificationToUsers', async (data: any) => {
    const { users, message, title, from, type } = data;
    const push_payload = {
        type: 'notification',
        payload: JSON.stringify({ message, title })
    };
    for (let i = 0; i < users?.length; i++) {
        try {
            const user = await User.findById(users[i]).lean();
            if(user) {
                const notification_data = await UserNotificationService.createUserNotificationIntoDB(
                    {
                        type,
                        title,
                        message,
                        user: user?._id,
                        is_read: false,
                        is_delete: false,
                        from
                    },
                );
                for (let index = 0; index < user?.fcm_token?.length; index++) {
                    await sendPushNotification({
                        fcm_token: user?.fcm_token[index],
                        title: title,
                        body: message,
                        payload: push_payload
                    });
                }
                notify(user?._id, "notification", notification_data)
            }
        } catch (error) {
            console.log(error);
        }
    }
});


export const notificationEmitter = emitter;

