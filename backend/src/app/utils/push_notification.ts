/* eslint-disable @typescript-eslint/no-explicit-any */
import {getMessaging} from 'firebase-admin/messaging';
import admin from './firebase.setting'

type TSendPushNotification = {
    fcm_token: string; 
    title: string; 
    body: string; 
    payload: any
}

// send push notification using FCM(v1)
export const sendPushNotification = async ({fcm_token, title, body, payload}: TSendPushNotification) => {
    try {
        const messaging = getMessaging(admin);
        const message = {
            notification: {
                title,
                body
            },
            data: payload,
            token: fcm_token,
        };
        return await sendMessage(messaging, message);
    } catch (e: any) {
        return e.message
    }
}

function sendMessage(messaging: any, message: any) {
    return new Promise((resolve, reject) => {
        // Send the FCM message
        messaging.send(message)
            .then((response: any) => {
                resolve(response);
            })
            .catch((error: any) => {
                reject(error);
            });
    });
}


/*
    const payload = {
        type: "login",
        payload: JSON.stringify({user: user?._id || '', role: user?.role || ''})
    }
    await sendPushNotification({fcm_token: body?.fcm_token || '', title: '01Supplies', body: 'Login successful', payload});
*/