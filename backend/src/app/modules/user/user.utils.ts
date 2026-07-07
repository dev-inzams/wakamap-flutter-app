import jwt, { JwtPayload } from 'jsonwebtoken';
import { z } from 'zod';

export const getUserCurrentRole = (user: any) => {
    if(user?.role === "admin" || user?.role === 'employee') {
        return user?.role;
    }
    return user?.current_role || user?.role;
}

export const createToken = (payload: any, secret: string, expiresIn: string) => {
    return jwt.sign(payload, secret, {expiresIn})
}

export const verifyToken = (token: string, secret: string) => {
    return jwt.verify(token, secret) as JwtPayload
}

export const validEmailCheck = (email: string) => {
    const emailSchema = z.string().email();
    return emailSchema.safeParse(email);
}