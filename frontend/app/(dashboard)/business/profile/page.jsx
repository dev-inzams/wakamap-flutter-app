"use client"
import React from 'react';
import {useFetch, userActionConfirm} from "@/hooks/hooks";
import {
    delUserBusinessProfile,
    getUserBusinessProfileList,
    updateUserBusinessProfile
} from "@/hooks/backend_helper";
import Table, {TableImage} from "@/components/common/common/table";
import PageTitle from "@/components/common/common/page-title";
import {useRouter} from "next/navigation";
import {Select} from "antd";
import moment from "moment";
import {Button} from "@/components/ui/button";

const BusinessProfile = () => {
    const router = useRouter()
    const [profiles, getUserProfiles, {loading, error}] = useFetch(getUserBusinessProfileList);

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
            dataField: 'images', text: 'Images',
            formatter: (images, data) => images && <div className="flex gap-x-2">
                {data?.images?.length > 0 ? (
                    <>
                        {data?.images?.slice(0, 3)?.map((image, index) => <TableImage key={index}
                                                                                      url={image || '/product.png'}/>)}
                    </>
                ) : (
                    <TableImage url={data?.image || ''}/>
                )}
            </div>
        },
        {
            dataField: 'uid', text: 'UID',
            formatter: uid => <span className='capitalize'>{uid}</span>
        },
        {
            dataField: 'category', text: 'Category',
            formatter: category => <span className='capitalize'>{category?.name}</span>
        },
        {
            dataField: 'name', text: 'Name',
            formatter: name => <span className='capitalize'>{name?.slice(0, 15) + (name?.length >= 15 ? ".." : "")}</span>
        },
        {
            dataField: 'price', text: 'Price',
            formatter: price => <span className='capitalize'>{"₦"}{price}</span>
        },
        {
            dataField: 'status', text: 'Status',
            formatter: (status, data) => (<Select
                style={{
                    width: "150px",
                    color: status === "approved" ?? "#58d68d"
                }}
                onChange={e => userActionConfirm(
                    updateUserBusinessProfile,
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
            dataField: 'createdAt', text: 'Joined At',
            formatter: createdAt => <span className='capitalize'>{moment(createdAt).format('lll')}</span>
        },
    ];

    const action = (
        <div className="flex justify-center items-center gap-x-2">
            <Button
                className={"bg-button_color-light hover:bg-button_color-primary"}
                onClick={() => {
                    router.push("/business/profile/add")
                }}
            >
                Add New Profile
            </Button>
        </div>)

    return (
        <section>
            <div className="bg-gray-50 p-4 rounded-md shadow-sm">
                <PageTitle title="Business User Profiles"/>
                <Table
                    columns={columns}
                    data={profiles}
                    pagination={true}
                    noActions={false}
                    action={action}
                    indexed={true}
                    shadow={false}
                    onEdit={data => {
                        router.push(`/business/profile/view?id=${data?._id}`)
                    }}
                    onDelete={delUserBusinessProfile}
                    onReload={getUserProfiles}
                    error={error}
                    loading={loading}
                />
            </div>
        </section>
    );
};

export default BusinessProfile;