"use client"
import {AppSidebar} from "@/components/app-sidebar"
import {
    Breadcrumb,
    BreadcrumbItem,
    BreadcrumbPage,
} from "@/components/ui/breadcrumb"
import {Separator} from "@/components/ui/separator"
import {
    SidebarInset,
    SidebarProvider,
    SidebarTrigger,
} from "@/components/ui/sidebar"
import React, {useEffect, useState} from "react";
import moment from "moment";
import {BellRing} from "lucide-react";
import {useSite} from "@/contexts/site";
import {useRouter} from "next/navigation";
import {Skeleton} from "antd";
import {useFetch} from "@/hooks/hooks";
import {getProfile} from "@/hooks/backend_helper";
import SidebarSkeleton from "@/components/dashboard/SidebarSkeleton";
import {BusinessSidebar} from "@/components/BusinessSidebar";

export default function Page({children}) {
    const [profile] = useFetch(getProfile);
    const site = useSite();
    const router = useRouter()

    useEffect(() => {
        if (!profile?._id) {
            const timeRef = setTimeout(() => {
                localStorage.removeItem("token");
                router.push("/login");
            }, 5000)
            return () => clearTimeout(timeRef)
        }
    }, [profile?._id])

    if (!profile?._id) {
        return <div className={"grid grid-cols-4"}>
            <div className="col-span-0 md:col-span-1 flex items-center justify-center flex-col gap-10">
                <SidebarSkeleton />
                <SidebarSkeleton />
                <SidebarSkeleton />
            </div>
            <div
                className={"col-span-3 h-screen flex justify-center flex-col gap-10 md:gap-16 items-center me-[10%]"}>
                <Skeleton active={true}/>
                <Skeleton active={true}/>
                <Skeleton active={true}/>
            </div>
        </div>
    }

    return (
        <SidebarProvider>
            {
                profile?.role === "admin" ?
                    <AppSidebar profile={profile} site={site}/>
                    :
                    <BusinessSidebar profile={profile} site={site} />
            }
            <SidebarInset>
                <header
                    className="flex justify-between h-16 shrink-0 items-center gap-2 transition-[width,height] ease-linear group-has-[[data-collapsible=icon]]/sidebar-wrapper:h-12"
                >
                    <div className="flex items-center gap-2 px-4">
                        <SidebarTrigger className="-ml-1"/>
                        <Separator orientation="vertical" className="mr-2 h-4"/>
                        <Breadcrumb>
                            <BreadcrumbItem>
                                <BreadcrumbPage>
                                    {profile?.role === "admin" && "Control Panel"}
                                    {profile?.role === "business" && "Business User Panel"}
                                </BreadcrumbPage>
                            </BreadcrumbItem>
                        </Breadcrumb>
                    </div>
                    <div className={"mr-5 flex justify-between items-center gap-2"}>
                        {/*clock*/}
                        <Clock/>
                        {/*notification*/}
                        <div className="border py-1 px-3 rounded-lg">
                            <BellRing
                                size={22}
                                className={"hover:text-teal-500 cursor-pointer"}
                                onClick={() => {
                                    if(profile?.role === "admin") {
                                        router.push("/admin/notification")
                                    } else if(profile?.role === "business") {
                                        router.push("/business/notification")
                                    } else {
                                        localStorage.removeItem("token");
                                        router.push("/login");
                                    }
                                }}
                            />
                        </div>
                    </div>
                </header>

                {/*main body*/}
                <div className="flex flex-1 flex-col p-4">
                    {children}
                </div>
            </SidebarInset>
        </SidebarProvider>
    );
}


const Clock = () => {
    const [time, setTime] = useState(null);
    const [mounted, setMounted] = useState(false);
    
    useEffect(() => {
        setMounted(true);
        setTime(moment());
        const interval = setInterval(() => setTime(moment()), 1000);
        return () => {
            clearInterval(interval);
        };
    }, []);
    
    if (!mounted) {
        return (
            <p className="mb-0 text-gray-700 hidden sm:block font-medium font-sans">Loading...</p>
        );
    }
    
    return (
        <p className="mb-0 text-gray-700 hidden sm:block font-medium font-sans">{time?.format('dd MMM YYYY, hh:mm:ss A')}</p>
    )
}