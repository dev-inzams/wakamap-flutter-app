"use client"
import React from 'react';
import PageTitle from "@/components/common/common/page-title";
import {BriefcaseBusiness, CircleDollarSign, Megaphone, User} from "lucide-react";
import {useSite} from "@/contexts/site";
import {fetchBusinessDashboard} from "@/hooks/backend_helper";
import {useFetch} from "@/hooks/hooks";

const BusinessPanel = () => {
    const [dashboard, setDashboard] = useFetch(fetchBusinessDashboard)
    const site = useSite()
    return (
        <div>
            <div className="bg-gray-50 p-4 rounded-md shadow-sm">
                <PageTitle title="Welcome"/>
                <div className={"bg-white p-4 rounded-md shadow-sm"}>
                    <div className={"grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4"}>
                        <div className={"grid grid-cols-3 border border-gray-300 bg-slate-100 rounded-md p-4"}>
                            <div className={"col-span-1 justify-items-center items-center"}>
                                <BriefcaseBusiness
                                    size={50}
                                    className={"p-1 text-button_color-light border border-gray-300 rounded-full"}
                                />
                            </div>
                            <div className={"col-span-2"}>
                                <h1 className={"text-gray-800 font-bold"}>{dashboard?.business || 0}</h1>
                                <h3 className={"text-black"}>Total Business Profile</h3>
                            </div>
                        </div>
                        <div className={"grid grid-cols-3 border border-gray-300 bg-slate-100 rounded-md p-4"}>
                            <div className={"col-span-1 justify-items-center items-center"}>
                                <Megaphone
                                    size={50}
                                    className={"p-1 text-button_color-light border border-gray-300 rounded-full"}
                                />
                            </div>
                            <div className={"col-span-2"}>
                                <h1 className={"text-gray-800 font-bold"}>{dashboard?.ads || 0}</h1>
                                <h3 className={"text-black"}>Total Ads</h3>
                            </div>
                        </div>
                        <div className={"grid grid-cols-3 border border-gray-300 bg-slate-100 rounded-md p-4"}>
                            <div className={"col-span-1 justify-items-center items-center"}>
                                <Megaphone
                                    size={50}
                                    className={"p-1 text-button_color-light border border-gray-300 rounded-full"}
                                />
                            </div>
                            <div className={"col-span-2"}>
                                <h1 className={"text-gray-800 font-bold"}>{dashboard?.active_ads || 0}</h1>
                                <h3 className={"text-black"}>Active Ads</h3>
                            </div>
                        </div>
                        <div className={"grid grid-cols-3 border border-gray-300 bg-slate-100 rounded-md p-4"}>
                            <div className={"col-span-1 justify-items-center items-center"}>
                                <CircleDollarSign
                                    size={50}
                                    className={"p-1 text-button_color-light border border-gray-300 rounded-full"}
                                />
                            </div>
                            <div className={"col-span-2"}>
                                <h1 className={"text-gray-800 font-bold"}>{site?.settings?.currency_symbol} {dashboard?.total_cost || 0}</h1>
                                <h3 className={"text-black"}>Total Cost</h3>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    );
};

export default BusinessPanel;