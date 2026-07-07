"use client"
import * as React from "react"
import {
    Users,
    BriefcaseBusiness,
    ChartBarStacked,
    FileBadge2
} from "lucide-react"
import {NavMain} from "@/components/nav-main"
import {NavUser} from "@/components/nav-user"
import {
    Sidebar,
    SidebarContent,
    SidebarFooter,
    SidebarHeader,
    SidebarRail,
} from "@/components/ui/sidebar"
import Image from "next/image"
import Link from "next/link";

const data = {
    user: {
        name: "WakaMap",
        email: "waka@gmail.com",
        avatar: "/assets/logo.svg",
    },
    navMain: [
        {
            title: "Dashboard",
            url: "/business",
            icon: ChartBarStacked
        },
        {
            title: "Profile",
            url: "/business/user",
            icon: Users
        },
        {
            title: "Business Profile",
            url: "/business/profile",
            icon: BriefcaseBusiness
        },
        {
            title: "Ad Management",
            url: "/business/ads",
            icon: FileBadge2
        },
    ],
}

export function BusinessSidebar({...props}) {
    return (
        <Sidebar collapsible="icon" {...props}>
            <SidebarHeader>
                <Link href={"/admin"}>
                    <Image
                        src={"/assets/logo.svg"}
                        width={100}
                        height={60}
                        className="mx-auto mt-2"
                        alt="logo"
                    />
                </Link>
            </SidebarHeader>

            <SidebarContent>
                <NavMain items={data?.navMain}/>
            </SidebarContent>

            <SidebarFooter>
                <NavUser site={props?.site} user={props?.profile || data?.user}/>
            </SidebarFooter>
            <SidebarRail/>
        </Sidebar>
    );
}
