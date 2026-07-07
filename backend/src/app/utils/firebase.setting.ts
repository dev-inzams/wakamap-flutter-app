/* eslint-disable @typescript-eslint/no-unused-vars */
/* eslint-disable no-undef */
/* eslint-disable @typescript-eslint/no-var-requires */
const { initializeApp , cert, applicationDefault,} = require('firebase-admin/app')
const {getAuth} = require('firebase-admin/auth')

const getFirebaseCredential = () => {
    const serviceAccountJson = process.env.FIREBASE_SERVICE_ACCOUNT_JSON;
    const serviceAccountBase64 = process.env.FIREBASE_SERVICE_ACCOUNT_BASE64;
    const serviceAccountPath = process.env.FIREBASE_SERVICE_ACCOUNT_PATH || process.env.GOOGLE_APPLICATION_CREDENTIALS;

    if (serviceAccountJson) {
        return cert(JSON.parse(serviceAccountJson));
    }

    if (serviceAccountBase64) {
        const decodedServiceAccount = Buffer.from(serviceAccountBase64, 'base64').toString('utf8');
        return cert(JSON.parse(decodedServiceAccount));
    }

    if (serviceAccountPath) {
        return cert(require(serviceAccountPath));
    }

    return applicationDefault();
}

const firebaseAdmin = initializeApp({
    credential: getFirebaseCredential(),
})
export default firebaseAdmin
