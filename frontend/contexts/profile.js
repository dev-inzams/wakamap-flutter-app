"use client"
import { useContext, createContext, useState, useEffect } from "react";
import { Spin } from "antd";
import {useRouter} from "next/navigation";
import {getProfile} from "@/hooks/backend_helper";

export const UserContext = createContext({ user: undefined });

export function UserContextProvider(props) {
    const [authenticated, setAuthenticated] = useState(false);
    const [user, setUser] = useState({});
    const router = useRouter();

    const verify = () => {
        getProfile().then((result) => {
            if (result?.success === true) {
                setUser(result?.data);
                setAuthenticated(true);
            }
        });
    };

    const logout = () => {
        if (authenticated) <Spin />;
        setAuthenticated(false);
        localStorage.removeItem("token");
        router.push("/login");
    };

    useEffect(() => {
        if (authenticated === false) {
            verify();
        }
    }, []);

    return (
        <UserContext.Provider value={{ user, logout, verify }}>
            {props.children}
        </UserContext.Provider>
    );
}

export const useUser = () => {
    return useContext(UserContext);
};