/* eslint-disable @typescript-eslint/no-explicit-any */
import {Server} from "socket.io";
import jwt from 'jsonwebtoken'
import config from "../config";

const secret =  config.jwt_access_secret

export const socket = (httpServer: any) => {
    const io = new Server(httpServer, {
        cors: {
            origin: '*',
        }
    });

    const users: any = {}

    const notifyAsync = async (_id: any, event: any, data: any) => {
        const connected = users[_id] || [];
        await Promise.all(connected.map((id: string) => {
            return new Promise((resolve: any) => {
                io.to(id).emit(event, data);
                resolve();
            });
        }));
    };

    io.on('connection', (socket) => {
        const token = socket?.handshake?.auth?.token || socket?.handshake?.headers?.token;
        let user : any
        if (token) {
            try {
                user = jwt.verify(token, secret as string)
                const connected = users[user._id] || []
                connected.push(socket.id)
                users[user._id] = connected
                // console.log(users);
            } catch (e) {
                return
            }
        }
        // socket.on("driver_location_update", async (data) => {
        //     await waypoints(data, io, notifyAsync)
        // })
        socket.on('disconnect', () => {
            if(user){
                let connected = users[user._id] || []
                connected = connected.filter((id: string) => id !== socket.id)
                users[user._id] = connected
            }
        });
    });

    const notify = (_id: any, event: any, data: any) => {
        const connected = users[_id] || []
        connected.forEach((id: string) => {
            io.to(id).emit(event, data)
        })
    }

    return {
        io,
        notify,
        notifyAsync
    }
}