"use client"
import MainNav from "@/components/MainNav";
import SiteFooter from "@/components/SiteFooter";
import React, {useEffect} from "react";

const navLinks = [
    {
        title: "Nearest Suggestions",
        href: "/nearest-suggestions",
    },
    {
        title: "Connect With Friends",
        href: "/connect-with-friends",
    },
    {
        title: "Place Code",
        href: "/place-code",
    },
    {
        title: "Business Profiles",
        href: "/business-profiles",
    },
    {
        title: "Targeted Ads",
        href: "/targeted-ads",
    },
];

const MainLayout = ({children}) => {

    return (
        <>
            <div className="flex min-h-screen flex-col">
                <header className="z-40 bg-background/60 backdrop-blur-md fixed top-0 left-0 right-0 border-b ">
                    <div className="flex h-20 items-center justify-between py-6 ">
                        <MainNav items={navLinks}/>
                    </div>
                </header>
                <main className="flex-1 pt-20 flex flex-col">{children}</main>
                <footer className="w-full border border-red-300 h-44">
                    <SiteFooter/>
                </footer>
            </div>
        </>
    );
};

export default MainLayout;
