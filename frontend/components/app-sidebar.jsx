"use client"
import * as React from "react"
import {
    AudioWaveform,
    Users,
    SlidersHorizontal,
    Command,
    GalleryVerticalEnd,
    Settings,
    BriefcaseBusiness,
    ChartBarStacked,
    User,
    Building2,
    FileBadge2,
    MessageSquare
} from "lucide-react"
import {NavMain} from "@/components/nav-main"
import {NavProjects} from "@/components/nav-projects"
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
    teams: [
        {
            name: "Acme Inc",
            logo: GalleryVerticalEnd,
            plan: "Enterprise",
        },
        {
            name: "Acme Corp.",
            logo: AudioWaveform,
            plan: "Startup",
        },
        {
            name: "Evil Corp.",
            logo: Command,
            plan: "Free",
        },
    ],
    navMain: [
        {
            title: "Service management",
            icon: SlidersHorizontal,
            items: [
                {
                    title: "Category",
                    url: "/admin/service/category",
                    icon: ChartBarStacked,
                },
            ],
        },
        {
            title: "User management",
            url: "/admin/user",
            icon: Users
        },
        {
            title: "Business Management",
            icon: BriefcaseBusiness,
            items: [
                {
                    title: "User",
                    url: "/admin/business/user",
                    icon: User,
                },
                {
                    title: "Profile",
                    url: "/admin/business/profile",
                    icon: Building2,
                },
            ],
        },
        {
            title: "Ad Management",
            url: "/admin/ad",
            icon: FileBadge2
        },
        {
            title: "Contact Management",
            url: "/admin/contact",
            icon: MessageSquare
        },
    ],
    projects: [
        {
            name: "Site Settings",
            url: "/admin/settings",
            icon: Settings,
        },
        // {
        //     name: "Payment Settings",
        //     url: "#",
        //     icon: Wallet,
        // },
    ],
}

export function AppSidebar({...props}) {
    return (
        <Sidebar collapsible="icon" {...props}>
            <SidebarHeader>
                {/* <TeamSwitcher teams={data.teams} /> */}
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
                <NavProjects projects={data.projects}/>
            </SidebarContent>

            <SidebarFooter>
                <NavUser site={props?.site} user={props?.profile || data?.user}/>
            </SidebarFooter>
            <SidebarRail/>
        </Sidebar>
    );
}
