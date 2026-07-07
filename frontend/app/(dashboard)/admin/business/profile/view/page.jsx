'use client'
import {useRouter, useSearchParams} from 'next/navigation'
import React, {useEffect, useState, Suspense} from "react"
import {getUserBusinessProfileList, updateUserBusinessProfile} from "@/hooks/backend_helper"
import PageTitle from "@/components/common/common/page-title";
import {Image, Select, Skeleton} from 'antd';
import {MailCheck, PhoneCall, SquarePen, UserCheck} from "lucide-react";
import {userActionConfirm} from "@/hooks/hooks";
import DotLoader from "react-spinners/DotLoader";
import {colors, statuses} from "@/lib/utils";
import Link from "next/link";

const BusinessUserProfileContent = () => {
    const searchParams = useSearchParams()
    const id = searchParams.get('id')
    const [businessProfile, setBusinessProfile] = useState({})
    const [refresh, setRefresh] = useState()
    const router = useRouter()

    useEffect(() => {
        (async () => {
            if (id) {
                const res = await getUserBusinessProfileList({_id: id})
                if (res?.success === true) {
                    setBusinessProfile(res?.data)
                }
            }
        })()
    }, [id, refresh])

    if (!businessProfile?._id) {
        return <div className={"flex items-center justify-center h-[80vh]"}>
            <DotLoader
                size={30}
                color="#0A97B0"
            />
        </div>
    }

    return (
        <div>
            <div className="bg-gray-50 p-4 rounded-md shadow-sm mb-10">
                <PageTitle title="Business Profile Information"/>
                <div className={"bg-white p-4 rounded-md shadow-sm"}>
                    <div>
                        <h4 className={"border-b border-gray-400 pb-2 mb-3"}>Image</h4>
                        {
                            businessProfile?.images?.map((image, index) => (
                                <Image
                                    width={100}
                                    height={70}
                                    src={image || "/assets/resort.png"}
                                    className={"object-fill rounded-md border border-gray-200 p-2"}
                                />
                            ))
                        }
                    </div>
                    <div className={"mt-2"}>
                        <h4 className={"border-b border-gray-400 pb-2 mb-3"}>General Information</h4>
                        <div className={"grid grid-cols-2 md:grid-cols-4 gap-2"}>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <SquarePen className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Business Profile Name</h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px] capitalize'}>{businessProfile?.name}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <MailCheck className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Contact Email</h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px]'}>{businessProfile?.contacts?.email}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <PhoneCall className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Contact Phone</h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px]'}>{businessProfile?.contacts?.phone}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <UserCheck className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Price</h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px] capitalize'}>{"₦"}{businessProfile?.price}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <UserCheck className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Business User</h4>
                                </div>
                                <p
                                    className={'ms-6 font-light text-[14px] capitalize underline text-teal-700 cursor-pointer'}
                                    onClick={() => router.push(`/admin/business/user/view?id=${businessProfile?.business_user?._id}`)}
                                    title={"View Business User"}
                                >
                                    {businessProfile?.business_user?.name || "N/A"}
                                </p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <UserCheck className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Website</h4>
                                </div>
                                <Link
                                    href={businessProfile?.contacts?.website || ""} className={'ms-6 underline text-teal-700 font-light text-[14px]'}
                                    target={"_blank"}
                                >
                                    {businessProfile?.contacts?.website}
                                </Link>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <UserCheck className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Address</h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px] capitalize'}>{businessProfile?.address}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <UserCheck className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Latitude</h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px] capitalize'}>{businessProfile?.position?.lat}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <UserCheck className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Longitude</h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px] capitalize'}>{businessProfile?.position?.lng}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <UserCheck className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Business Category</h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px] capitalize'}>{businessProfile?.category?.name}</p>
                            </div>
                        </div>
                        <div className={"border inline-block py-3 px-5 rounded-md mt-2"}>
                            <div className={"flex items-center gap-2"}>
                                <UserCheck className={"text-cyan-600"} size={16}/>
                                <h4 className={""}>Description</h4>
                            </div>
                            <p className={'ms-6 font-light text-[14px] capitalize'}>{businessProfile?.description}</p>
                        </div>
                    </div>
                    <div className={"mt-4 pb-3"}>
                        <h4 className={"border-b border-gray-400 pb-2 mb-3"}>Account Status</h4>
                        <div>
                            <Select
                                style={{
                                    width: "100%",
                                }}
                                size={"large"}
                                onChange={e => userActionConfirm(
                                    updateUserBusinessProfile,
                                    {_id: businessProfile?._id, status: e},
                                    setRefresh,
                                    'Do you want to update this user status?',
                                    'Yes',
                                    "",
                                    true,
                                    false,
                                )}
                                options={[
                                    {
                                        value: "pending",
                                        label: <span className={"text-blue-600"}>Pending</span>,
                                    },
                                    {
                                        value: "approved",
                                        label: <span className={"text-emerald-600"}>Approved</span>,
                                    },
                                    {
                                        value: "cancelled",
                                        label: <span className={"text-amber-600"}>Cancelled</span>,
                                    },
                                    {
                                        value: "suspended",
                                        label: <span className={"text-red-600"}>Suspended</span>,
                                    },
                                ]}
                                placeholder={<span className={colors[businessProfile?.status]}>{statuses[businessProfile?.status]}</span>}
                            />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    )
}

const BusinessUserProfileView = () => {
    return (
        <Suspense fallback={<div><Skeleton active/></div>}>
            <BusinessUserProfileContent/>
        </Suspense>
    )
}

export default BusinessUserProfileView
