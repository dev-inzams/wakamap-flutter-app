"use client"
import React, {useState} from 'react';
import {useFetch, userActionConfirm} from "@/hooks/hooks";
import {
    delBusinessProfileAd,
    getBusinessProfileAds,
    updateBusinessProfileAd
} from "@/hooks/backend_helper";
import Table, {TableImage} from "@/components/common/common/table";
import PageTitle from "@/components/common/common/page-title";
import {Modal, Select} from "antd";
import moment from "moment";
import {Copy} from "lucide-react";
import {MdDiscount, MdOutlineClose} from "react-icons/md";
import {Button} from "@/components/ui/button";
import {useRouter} from "next/navigation";

const BusinessProfileAds = () => {
    const router = useRouter()
    const [profiles, getUserProfiles, {loading, error}] = useFetch(getBusinessProfileAds);
    const [isModalVisible, setIsModalVisible] = useState(false);
    const [adData, setAdData] = useState();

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

    let columns = [
        {
            dataField: 'banner_images', text: 'Banners',
            formatter: (banner_images, data) => banner_images && <div className="flex gap-x-2">
                {data?.banner_images?.length > 0 ? (
                    <>
                        {data?.banner_images?.slice(0, 3)?.map((image, index) => <TableImage key={index}
                                                                                             url={image || '/product.png'}/>)}
                    </>
                ) : (
                    <TableImage url={data?.image || ''}/>
                )}
            </div>
        },
        {
            dataField: 'business_profile_service', text: 'Profile Name',
            formatter: business_profile_service => <span className='capitalize'>{business_profile_service?.name?.slice(0, 15) + (name?.length >= 15 ? ".." : "")}</span>
        },
        {
            dataField: 'business_user', text: 'Email',
            formatter: business_user => <span className=''>{business_user?.email}</span>
        },
        {
            dataField: 'coupon_code', text: 'Coupon Code',
            formatter: coupon_code => <span className=''>{coupon_code}</span>
        },
        {
            dataField: 'time_range', text: 'Time Range',
            formatter: time_range => <span className='capitalize'>{`${moment(time_range?.start)?.format('LT')} - ${moment(time_range?.end).format('LT')}`}</span>
        },
        {
            dataField: 'per_day_frequency_display', text: 'Per Day View',
            formatter: per_day_frequency_display => <span className='capitalize'>{per_day_frequency_display}{" Time"}</span>
        },
        {
            dataField: 'budget', text: 'Budget',
            formatter: price => <span className='capitalize'>{"₦ "}{price}</span>
        },
        {
            dataField: 'status', text: 'Status',
            formatter: (status, data) => (<Select
                style={{
                    width: "150px",
                    color: status === "approved" ?? "#58d68d"
                }}
                onChange={e => userActionConfirm(
                    updateBusinessProfileAd,
                    {_id: data?._id, status: e},
                    getUserProfiles,
                    'Do you want to update this profile status?',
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
                placeholder={<span className={colors[status]}>{statuses[status]}</span>}
            />)
        },
        {
            dataField: 'createdAt', text: 'Created At',
            formatter: createdAt => <span className='capitalize'>{moment(createdAt).format('lll')}</span>
        },
    ];

    const action = (
        <div className="flex justify-center items-center gap-x-2">
            <Select
                size={'large'}
                style={{
                    width: "200px",
                }}
                onChange={e => getUserProfiles({status: e})}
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
                placeholder={"Filter Ads by status"}
                allowClear={true}
            />
            <Button
                className={"bg-button_color-light hover:bg-button_color-primary"}
                onClick={() => {
                    router.push('/business/ads/new')
                }}
            >
                New Advertisement
            </Button>
        </div>)

    return (
        <section>
            <div className="bg-gray-50 p-4 rounded-md shadow-sm">
                <PageTitle title="Advertisement List"/>
                <Table
                    columns={columns}
                    data={profiles}
                    pagination={true}
                    action={action}
                    noActions={false}
                    indexed={true}
                    shadow={false}
                    onView={data => {
                        setAdData(data)
                        setIsModalVisible(true)
                    }}
                    onDelete={delBusinessProfileAd}
                    onEdit={data => {
                        router.push('/business/ads/new')
                    }}
                    onReload={getUserProfiles}
                    error={error}
                    loading={loading}
                />
            </div>

            <Modal
                title={`View Ads`}
                open={isModalVisible}
                onCancel={() => setIsModalVisible(false)}
                destroyOnClose
                footer={null}
            >

                <div className={"grid grid-cols-2 gap-3 mt-5"}>
                    {/*details*/}
                    <div className={"flex flex-col gap-2"}>
                        <h4><span className={"font-semibold"}>Business Profile:</span> {adData?.business_profile_service?.name}</h4>
                        <h4><span className={"font-semibold"}>Coupon Code:</span> {adData?.coupon_code}</h4>
                        <h4><span className={"font-semibold"}>Time Range:</span> {`${moment(adData?.time_range?.start)?.format('LT')} - ${moment(adData?.time_range?.end).format('LT')}`}</h4>
                        <h4><span className={"font-semibold"}>Per Day How Much Time:</span> {adData?.per_day_frequency_display}</h4>
                        <h4><span className={"font-semibold"}>Payment Status:</span> {'N/A'}</h4>
                    </div>
                    {/*image*/}
                    <div className={'flex justify-between'}>
                        <div className={"relative"}>
                            <img
                                src={"/assets/ads.jpg"}
                                className={"h-[500px] w-[350px]"}
                            />
                            <div className={"absolute top-[40%] left-1/2 -translate-x-1/2 rounded-md bg-white p-2"}>
                                <div className={"py-2 flex justify-between items-center"}>
                                    <div className={"py-2 flex gap-2 items-center"}>
                                        <p className={"text-emerald-600"}><MdDiscount size={15}/></p>
                                        <p className={"text-emerald-600"}>Promotional Ads</p>
                                    </div>
                                    <p className={"text-emerald-600"}><MdOutlineClose size={15}/></p>
                                </div>
                                <div className={'w-[200px]'}>
                                    {
                                        adData?.banner_images?.length > 0 &&
                                        <img
                                            src={adData?.banner_images[0]}
                                            className={"object-fill object-center rounded-md"}
                                        />
                                    }
                                </div>
                                <div>
                                    <div className={"flex justify-evenly items-center py-2"}>
                                        <p className={"text-emerald-600"}>{adData?.coupon_code}</p>
                                        <p className={"text-emerald-600"}><Copy size={15}/></p>
                                    </div>
                                    <p className={"border-[1px] border-green-700"}></p>
                                    <p className={"text-center text-gray-500 text-[12px]"}>Coupon Code</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </Modal>
        </section>
    );
};

export default BusinessProfileAds;