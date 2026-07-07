"use client"
import {createContext, useContext, useEffect, useState} from "react"
import {fetchSiteSettings} from "@/hooks/backend_helper";

const SiteContext = createContext({})

export function SettingContextProvider(props) {
    const [settings, setSettings] = useState({});

    const verify = () => {
        fetchSiteSettings().then((result) => {
            if (result?.success === true) {
                setSettings(result?.data);
            }
        });
    };

    useEffect(() => {
        verify();
    }, []);

    return (
        <SiteContext.Provider value={{ settings }}>
            {props.children}
        </SiteContext.Provider>
    );
}

export const useSite = () => useContext(SiteContext)
export default SiteContext