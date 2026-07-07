'use client'
import {useSearchParams} from 'next/navigation'
import React, {useEffect, useState, Suspense} from "react"
import {getProfileById, updateUser} from "@/hooks/backend_helper"
import PageTitle from "@/components/common/common/page-title";
import {Image, Select, Skeleton} from 'antd';
import {Building2, Flag, MailCheck, MapPin, MapPinned, Milestone, PhoneCall, SquarePen, UserCheck} from "lucide-react";
import {userActionConfirm} from "@/hooks/hooks";
import DotLoader from "react-spinners/DotLoader";

const UserViewContent = () => {
    const searchParams = useSearchParams()
    const id = searchParams.get('id')
    const [user, setUser] = useState({})
    const [refresh, setRefresh] = useState()
    const statuses = {
        pending: "Pending",
        approved: "Approved",
        cancelled: "Cancelled",
        suspended: "Suspended",
    }
    const colors = {
        pending: "text-blue-600",
        approved: "text-emerald-600",
        cancelled: "text-amber-600",
        suspended: "text-red-600",
    }
    useEffect(() => {
        (async () => {
            if (id) {
                const res = await getProfileById({_id: id})
                if (res?.success === true) {
                    setUser(res?.data)
                }
            }
        })()
    }, [id,refresh])

    if(!user?._id) {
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
                <PageTitle title="User Information"/>
                <div className={"bg-white p-4 rounded-md shadow-sm"}>
                    <div>
                        <h4 className={"border-b border-gray-400 pb-2 mb-3"}>Image</h4>
                        <Image
                            width={100}
                            src={user?.image || "/assets/profile.png"}
                            className={"rounded-md border border-gray-200 p-2"}
                        />
                    </div>
                    <div className={"mt-2"}>
                        <h4 className={"border-b border-gray-400 pb-2 mb-3"}>General Information</h4>
                        <div className={"grid grid-cols-2 md:grid-cols-4 gap-2"}>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <SquarePen className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Name </h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px] capitalize'}>{user?.name}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <MailCheck className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Email </h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px]'}>{user?.email}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <PhoneCall className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Phone </h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px]'}>{user?.phone}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <UserCheck className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Gender </h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px] capitalize'}>{user?.gender}</p>
                            </div>
                        </div>
                    </div>
                    <div className={"mt-4"}>
                        <h4 className={"border-b border-gray-400 pb-2 mb-3"}>Address Information</h4>
                        <div className={"grid grid-cols-2 md:grid-cols-4 gap-2"}>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <MapPin className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Present Address</h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px] capitalize'}>{user?.address?.present}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <MapPin className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Permanent Address</h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px]'}>{user?.address?.permanent}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <Milestone className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Postcode/Zip </h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px]'}>{user?.address?.zip_code}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <Building2 className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>City</h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px] capitalize'}>{user?.address?.city}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <Flag className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>State</h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px] capitalize'}>{user?.address?.state}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <MapPinned className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Country</h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px] capitalize'}>{user?.address?.country}</p>
                            </div>
                        </div>
                    </div>
                    <div className={"mt-4"}>
                        <h4 className={"border-b border-gray-400 pb-2 mb-3"}>Social Information</h4>
                        <div className={"grid grid-cols-2 md:grid-cols-4 gap-2"}>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <SquarePen className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Facebook Link </h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px] capitalize'}>{user?.social_links?.facebook}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <MailCheck className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Instagram Link </h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px]'}>{user?.social_links?.instagram}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <PhoneCall className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>Linkedin Link </h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px]'}>{user?.social_links?.linkedin}</p>
                            </div>
                            <div className={"border inline-block py-3 px-5 rounded-md "}>
                                <div className={"flex items-center gap-2"}>
                                    <UserCheck className={"text-cyan-600"} size={16}/>
                                    <h4 className={""}>YouTube Link </h4>
                                </div>
                                <p className={'ms-6 font-light text-[14px] capitalize'}>{user?.social_links?.youtube}</p>
                            </div>
                            {
                                user?.social_links?.twitter &&
                                <div className={"border inline-block py-3 px-5 rounded-md "}>
                                    <div className={"flex items-center gap-2"}>
                                        <UserCheck className={"text-cyan-600"} size={16}/>
                                        <h4 className={""}>Twitter Link </h4>
                                    </div>
                                    <p className={'ms-6 font-light text-[14px] capitalize'}>{user?.social_links?.twitter}</p>
                                </div>
                            }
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
                                    updateUser,
                                    {_id: user?._id, status: e},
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
                                placeholder={<span className={colors[user?.status]}>{statuses[user?.status]}</span>}
                            />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    )
}

const UserView = () => {
    return (
        <Suspense fallback={<div> <Skeleton active /> </div>}>
            <UserViewContent/>
        </Suspense>
    )
}

export default UserView
