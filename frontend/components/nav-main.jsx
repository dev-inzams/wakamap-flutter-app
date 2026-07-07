"use client"
import {ChevronRight} from "lucide-react";
import {
    Collapsible,
    CollapsibleContent,
    CollapsibleTrigger,
} from "@/components/ui/collapsible"
import {
    SidebarGroup,
    SidebarGroupLabel,
    SidebarMenu,
    SidebarMenuButton,
    SidebarMenuItem,
    SidebarMenuSub,
    SidebarMenuSubButton,
    SidebarMenuSubItem,
} from "@/components/ui/sidebar"
import Link from "next/link";
import {useRouter} from "next/navigation";

export function NavMain({items}) {
    const router = useRouter();
    return (
        (<SidebarGroup>
            <SidebarGroupLabel>Service Management</SidebarGroupLabel>
            <SidebarMenu>
                {items.map((item, ind) => (
                    <Collapsible
                        key={item?.title + ind}
                        asChild
                        defaultOpen={item?.isActive}
                        className="group/collapsible">
                        <SidebarMenuItem>
                            <CollapsibleTrigger asChild>
                                <SidebarMenuButton tooltip={item?.title} onClick={() => item?.url && router.push(item?.url)}>
                                    {item?.icon && <item.icon/>}
                                    {
                                        <span>
                                            {item?.title}
                                        </span>
                                    }
                                    {
                                        item?.items?.length > 0 &&
                                        <ChevronRight
                                            className="ml-auto transition-transform duration-200 group-data-[state=open]/collapsible:rotate-90"
                                        />
                                    }
                                </SidebarMenuButton>
                            </CollapsibleTrigger>
                            {
                                item?.items?.length > 0 &&
                                <CollapsibleContent>
                                    <SidebarMenuSub>
                                        {item?.items?.map((subItem, i) => (
                                            <SidebarMenuSubItem key={subItem?.title + i}>
                                                <SidebarMenuSubButton asChild>
                                                    <Link href={subItem?.url}>
                                                        {subItem?.icon && <subItem.icon/>}
                                                        <span>{subItem?.title}</span>
                                                    </Link>
                                                </SidebarMenuSubButton>
                                            </SidebarMenuSubItem>
                                        ))}
                                    </SidebarMenuSub>
                                </CollapsibleContent>
                            }
                        </SidebarMenuItem>
                    </Collapsible>
                ))}
            </SidebarMenu>
        </SidebarGroup>)
    );
}
